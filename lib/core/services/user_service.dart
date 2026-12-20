import 'dart:developer';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';
import 'package:herafi_app/core/app/constant/data/app_list.dart';
import 'package:herafi_app/core/services/supabase.dart';
import 'package:herafi_app/features/profile/domin/model/review_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide User;

class UserService {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final SupabaseClient supabase;

  UserService({
    required this.firestore,
    required this.auth,
    required this.supabase,
  });

  late String? userId = auth.currentUser?.uid;

  Future<List<ReviewModel>> getReviews({required String providerId}) async {
    final snapshot = await firestore
        .collection('users')
        .doc(providerId)
        .collection('reviews')
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs.map((doc) => ReviewModel.fromMap(doc.data())).toList();
  }

  Future<bool> hasUserReviewed({required String providerId}) async {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) return false;

    final review = await firestore
        .collection('users')
        .doc(providerId)
        .collection('reviews')
        .doc(currentUserId)
        .get();

    return review.exists;
  }

  Future<void> addReview({
    required String providerId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
  }) async {
    if (providerId.isEmpty || userId.isEmpty) {
      throw ArgumentError('Craftsman and user IDs are required.');
    }
    if (rating < 1 || rating > 5) {
      throw ArgumentError.value(rating, 'rating', 'Must be between 1 and 5.');
    }

    final craftsmanRef = firestore.collection('users').doc(providerId);
    final reviewRef = craftsmanRef.collection('reviews').doc(userId);

    await firestore.runTransaction<void>((transaction) async {
      final craftsmanSnapshot = await transaction.get(craftsmanRef);

      if (!craftsmanSnapshot.exists) {
        throw FirebaseException(
          plugin: 'cloud_firestore',
          code: 'not-found',
          message: 'Craftsman profile not found.',
        );
      }

      final data = craftsmanSnapshot.data() ?? <String, dynamic>{};
      final currentRating = (data['rating'] as num?)?.toDouble() ?? 0;
      final currentCount = (data['reviewsCount'] as num?)?.toInt() ?? 0;
      final newCount = currentCount + 1;
      final newRating = ((currentRating * currentCount) + rating) / newCount;

      transaction.set(reviewRef, {
        'userId': userId,
        'userName': userName,
        'rating': rating,
        'comment': comment,
        'createdAt': FieldValue.serverTimestamp(),
      });
      transaction.update(craftsmanRef, {
        'rating': double.parse(newRating.toStringAsFixed(1)),
        'reviewsCount': newCount,
      });
    });
  }

  Future<ServiceProviderModel?> getProviderData() async {
    final currentUserId = auth.currentUser?.uid;

    if (currentUserId == null) return null;

    final doc = await firestore.collection('users').doc(currentUserId).get();

    final data = doc.data();

    if (data == null) return null;

    return ServiceProviderModel.fromMap(data);
  }

  Future<UserModel?> getClientData() async {
    final currentUserId = auth.currentUser?.uid;

    if (currentUserId == null) return null;

    final doc = await firestore.collection('users').doc(currentUserId).get();

    final data = doc.data();

    if (data == null) return null;

    return UserModel.fromMap(data);
  }

  Future<ServiceProviderModel?> getHerafiById({
    required String providerId,
  }) async {
    final doc = await firestore.collection('users').doc(providerId).get();
    final data = doc.data();

    return data == null ? null : ServiceProviderModel.fromMap(data);
  }

  /// Update Client Profile
  Future<void> updateClientProfile({
    required UserModel user,
    Uint8List? selectedImage,
  }) async {
    if (userId == null) {
      throw Exception('not_authenticated');
    }

    final userRef = firestore.collection('users').doc(userId);

    // Get old image
    final snapshot = await userRef.get();
    final oldImageUrl = snapshot.data()?['imageUrl'] as String?;

    // Upload new image
    final newImageUrl = await _uploadNewImage(selectedImage: selectedImage);

    final imageUrl = newImageUrl ?? user.imageUrl;

    // Client data only
    final profile = {
      'id': user.id,
      'name': user.name,
      'role': AccountType.client.name,
      'phone': user.phone,
      'phoneNumber': user.phone,
      'imageUrl': imageUrl,
    };

    // Update Firestore
    await userRef.update(profile);

    // Delete old image after successful update
    await _deleteOldImage(oldImageUrl: oldImageUrl, newImageUrl: newImageUrl);
  }

  /// Update Service Provider Profile
  Future<void> updateProviderProfile({
    required ServiceProviderModel provider,
    Uint8List? selectedImage,
  }) async {
    if (userId == null) {
      throw Exception('not_authenticated');
    }

    final userRef = firestore.collection('users').doc(userId);

    // Get old image
    final snapshot = await userRef.get();
    final oldImageUrl = snapshot.data()?['imageUrl'] as String?;

    // Upload new image
    final newImageUrl = await _uploadNewImage(selectedImage: selectedImage);

    final imageUrl = newImageUrl ?? provider.imageUrl;

    // Provider data only
    final profile = provider.copyWith(
      name: provider.name,
      phoneNumber: provider.phoneNumber,
      whatsappNumber: provider.whatsappNumber,
      imageUrl: imageUrl,
      latitude: provider.latitude,
      longitude: provider.longitude,
      jobTitle: provider.jobTitle,
      location: provider.location,
      description: provider.description,
    );

    // Update Firestore
    await userRef.update(profile.toProfileMap());

    // Delete old image after successful update
    await _deleteOldImage(oldImageUrl: oldImageUrl, newImageUrl: newImageUrl);
  }

  /// Upload new image
  Future<String?> _uploadNewImage({required Uint8List? selectedImage}) async {
    if (selectedImage == null) return null;

    final imageUrl = await SupabaseService(
      supabase: Supabase.instance.client,
    ).uploadImage(fileBytes: selectedImage, fileExtension: 'jpg');

    if (imageUrl == null || imageUrl.isEmpty) {
      throw Exception('Image upload failed');
    }

    return imageUrl;
  }

  /// Delete old image
  Future<void> _deleteOldImage({
    required String? oldImageUrl,
    required String? newImageUrl,
  }) async {
    if (newImageUrl == null ||
        oldImageUrl == null ||
        oldImageUrl.isEmpty ||
        oldImageUrl == newImageUrl) {
      return;
    }

    await SupabaseService(supabase: supabase).deleteImageByUrl(oldImageUrl);
  }

  Future<void> deleteUserData() async {
    await FirebaseAuth.instance.authStateChanges().first;

    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      throw StateError('not_authenticated');
    }

    // ← أهم سطر: قبل ما نمسح أي حاجة
    await _ensureRecentLogin(currentUser);

    final uid = currentUser.uid;
    final userRef = firestore.collection('users').doc(uid);

    // 1) اقرأ رابط الصورة قبل أي حذف
    final snapshot = await userRef.get();
    if (!snapshot.exists) {
      await _deleteAuthAccount(currentUser);
      return;
    }
    final imageUrl = snapshot.data()?['imageUrl'] as String?;

    // 2) اجمع المراجع المطلوب حذفها
    final refsToDelete = <String, DocumentReference>{};

    // 2a) المراجعات المكتوبة في أي مكان (محتاج collection group index على userId)
    final submittedReviews = await firestore
        .collectionGroup('reviews')
        .where('userId', isEqualTo: uid)
        .get();
    for (final d in submittedReviews.docs) {
      refsToDelete[d.reference.path] = d.reference;
    }

    // 2b) المراجعات تحت users/{uid}/reviews
    final ownReviews = await userRef.collection('reviews').get();
    for (final d in ownReviews.docs) {
      refsToDelete[d.reference.path] = d.reference;

      for (final nestedName in ['comments', 'attachments']) {
        final nested = await d.reference.collection(nestedName).get();
        for (final nd in nested.docs) {
          refsToDelete[nd.reference.path] = nd.reference;
        }
      }
    }

    // 3) الحذف على دفعات
    const chunkSize = 400;
    final refs = refsToDelete.values.toList();
    for (var i = 0; i < refs.length; i += chunkSize) {
      final batch = firestore.batch();
      for (final ref in refs.skip(i).take(chunkSize)) {
        batch.delete(ref);
      }
      await batch.commit();
    }

    // 4) حذف وثيقة المستخدم
    await userRef.delete();

    // 5) Best effort: حذف الصورة من Supabase
    if (imageUrl != null && imageUrl.isNotEmpty) {
      try {
        await SupabaseService(supabase: supabase).deleteImageByUrl(imageUrl);
      } catch (e) {
        log('Skipping image deletion: $e');
      }
    }

    // 6) حذف حساب Firebase Auth (آخر خطوة)
    await _deleteAuthAccount(currentUser);
  }

  Future<void> _deleteAuthAccount(User currentUser) async {
    try {
      await currentUser.delete();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        throw StateError('requires_recent_login');
      }
      rethrow;
    }
  }

  Future<void> _ensureRecentLogin(User user) async {
    // true = يجبر تحديث التوكن عشان authTime يتحدث بعد الـ reauth
    final token = await user.getIdTokenResult(true);
    final authTime = token.authTime;

    if (authTime == null ||
        DateTime.now().difference(authTime) > const Duration(minutes: 4)) {
      throw StateError('requires_recent_login');
    }
  }
}
