import 'dart:developer';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/services/supabase.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';
import 'package:herafi_app/features/profile/domin/model/review_model.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String? get userId => FirebaseAuth.instance.currentUser?.uid;

  Future<void> upsertGoogleUser({required UserEntity user}) =>
      upsertUser(user: user);

  Future<void> upsertUser({required UserEntity user}) async {
    if (userId != user.uid) {
      throw StateError('google_user_mismatch');
    }

    final userRef = _firestore.collection('users').doc(user.uid);

    await _firestore.runTransaction<void>((transaction) async {
      final snapshot = await transaction.get(userRef);
      final existingData = snapshot.data() ?? <String, dynamic>{};
      final updates = <String, dynamic>{'uid': user.uid};

      if (user.name.trim().isNotEmpty &&
          (existingData['name'] as String?)?.trim().isNotEmpty != true) {
        updates['name'] = user.name;
      }
      if (user.email.isNotEmpty) {
        updates['email'] = user.email;
      }
      if (user.photoUrl != null &&
          (existingData['photoUrl'] as String?)?.isNotEmpty != true) {
        updates['photoUrl'] = user.photoUrl;
      }

      if (!snapshot.exists) {
        updates
          ..['role'] = ServiceProviderRole.user.name
          ..['createdAt'] = FieldValue.serverTimestamp()
          ..['profileCompleted'] = false;
      }

      transaction.set(userRef, updates, SetOptions(merge: true));
    });
  }

  Future<void> createUserProfile({required ServiceProviderModel herafi}) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      throw StateError('not_authenticated');
    }
    if (currentUser.uid != herafi.id) {
      throw StateError('profile_user_mismatch');
    }

    final userRef = _firestore.collection('users').doc(currentUser.uid);
    await _firestore.runTransaction<void>((transaction) async {
      final snapshot = await transaction.get(userRef);
      final existingData = snapshot.data() ?? <String, dynamic>{};

      if (existingData['profileCompleted'] == true) {
        throw StateError('profile_already_completed');
      }

      final profile = herafi.toMap()
        ..remove('createdAt')
        ..addAll({
          'uid': currentUser.uid,
          'email': currentUser.email ?? '',
          'photoUrl': currentUser.photoURL,
          'profileCompleted': true,
        });
      if (!snapshot.exists || existingData['createdAt'] == null) {
        profile['createdAt'] = FieldValue.serverTimestamp();
      }

      transaction.set(userRef, profile, SetOptions(merge: true));
    });
  }

  Future<bool> checkProfileCompleted() async {
    final currentUserId = userId;
    if (currentUserId == null) {
      throw StateError('not_authenticated');
    }

    final userRef = _firestore.collection('users').doc(currentUserId);
    return _firestore.runTransaction<bool>((transaction) async {
      final snapshot = await transaction.get(userRef);
      final data = snapshot.data();
      if (data == null) return false;

      final profileCompleted = data['profileCompleted'];
      if (profileCompleted is bool) return profileCompleted;
      if (!_hasCompleteLegacyProfile(data)) return false;

      transaction.update(userRef, {'profileCompleted': true});
      return true;
    });
  }

  bool _hasCompleteLegacyProfile(Map<String, dynamic> data) {
    final name = data['name'];
    final rawRole = data['role'];
    if (name is! String || name.trim().isEmpty || rawRole is! String) {
      return false;
    }

    ServiceProviderRole? role;
    for (final candidate in ServiceProviderRole.values) {
      if (candidate.name == rawRole) {
        role = candidate;
        break;
      }
    }
    if (role == null) return false;
    if (role == ServiceProviderRole.user) return true;

    final phoneNumber = data['phoneNumber'];
    final jobTitle = data['jobTitle'];
    return phoneNumber is String &&
        phoneNumber.trim().isNotEmpty &&
        jobTitle is List &&
        jobTitle.any((job) => job is String && job.trim().isNotEmpty);
  }

  Future<List<ReviewModel>> getReviews({required String herafiId}) async {
    final snapshot = await _firestore
        .collection('users')
        .doc(herafiId)
        .collection('reviews')
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs.map((doc) => ReviewModel.fromMap(doc.data())).toList();
  }

  Future<bool> hasUserReviewed({required String herafiId}) async {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) return false;

    final review = await _firestore
        .collection('users')
        .doc(herafiId)
        .collection('reviews')
        .doc(currentUserId)
        .get();

    return review.exists;
  }

  Future<void> addReview({
    required String herafiId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
  }) async {
    if (herafiId.isEmpty || userId.isEmpty) {
      throw ArgumentError('Craftsman and user IDs are required.');
    }
    if (rating < 1 || rating > 5) {
      throw ArgumentError.value(rating, 'rating', 'Must be between 1 and 5.');
    }

    final craftsmanRef = _firestore.collection('users').doc(herafiId);
    final reviewRef = craftsmanRef.collection('reviews').doc(userId);

    await _firestore.runTransaction<void>((transaction) async {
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

  Future<ServiceProviderModel?> getHerafiData() async {
    final currentUserId = userId;
    if (currentUserId == null) return null;
    final doc = await _firestore.collection('users').doc(currentUserId).get();
    final data = doc.data();

    return data == null ? null : _serviceProviderFromMap(doc.id, data);
  }

  Future<ServiceProviderModel?> getHerafiById({
    required String herafiId,
  }) async {
    final doc = await _firestore.collection('users').doc(herafiId).get();
    final data = doc.data();

    return data == null ? null : _serviceProviderFromMap(doc.id, data);
  }

  ServiceProviderModel _serviceProviderFromMap(
    String documentId,
    Map<String, dynamic> data,
  ) {
    final normalizedData = Map<String, dynamic>.from(data);
    normalizedData['id'] ??= normalizedData['uid'] ?? documentId;
    normalizedData['imageUrl'] ??= normalizedData['photoUrl'] ?? '';
    final createdAt = normalizedData['createdAt'];
    if (createdAt is Timestamp) {
      normalizedData['createdAt'] = createdAt.toDate().toIso8601String();
    }

    return ServiceProviderModel.fromMap(normalizedData);
  }

  Future<void> updateProfileData({
    required ServiceProviderModel herafi,
    required Uint8List? selectedImage,
  }) async {
    if (userId == null) {
      throw Exception('not_authenticated');
    }

    final userRef = _firestore.collection('users').doc(userId);

    // 1. اقرأ الرابط القديم قبل أي تغيير
    final snapshot = await userRef.get();
    final oldImageUrl = snapshot.data()?['imageUrl'] as String?;

    // 2. ارفع الصورة الجديدة لو موجودة
    String? newImageUrl;
    if (selectedImage != null) {
      newImageUrl = await SupabaseService().uploadImage(
        fileBytes: selectedImage,
        fileExtension: 'jpg',
      );
      if (newImageUrl != null) {
        herafi = herafi.copyWith(imageUrl: newImageUrl);
      }
    }

    // 3. حدّث بيانات المستخدم
    final profile = herafi.toProfileMap()..remove('createdAt');
    await userRef.update(profile);

    // 4. امسح القديمة بعد نجاح التحديث
    final shouldDeleteOld =
        newImageUrl != null &&
        oldImageUrl != null &&
        oldImageUrl.isNotEmpty &&
        oldImageUrl != newImageUrl;

    if (shouldDeleteOld) {
      await SupabaseService().deleteImageByUrl(oldImageUrl);
    }
  }

  Future<void> deleteUserData() async {
      await FirebaseAuth.instance.authStateChanges().first;

    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      throw StateError('not_authenticated');
    }

    final uid = currentUser.uid;
    final userRef = _firestore.collection('users').doc(uid);

    // 1) اقرأ رابط الصورة قبل أي حذف
    final snapshot = await userRef.get();
    if (!snapshot.exists) {
      await _deleteAuthAccount(currentUser);
      return;
    }
    final imageUrl = snapshot.data()?['imageUrl'] as String?;

    // 2) اجمع المراجع المطلوب حذفها
    final refsToDelete = <String, DocumentReference>{};

    // 2a) المراجعات المكتوبة في أي مكان (collection group)
    final submittedReviews = await _firestore
        .collectionGroup('reviews')
        .where('userId', isEqualTo: uid)
        .get();
    for (final d in submittedReviews.docs) {
      refsToDelete[d.reference.path] = d.reference;
    }

    // 2b) المراجعات الموجودة تحت users/{uid}/reviews
    final ownReviews = await userRef.collection('reviews').get();
    for (final d in ownReviews.docs) {
      refsToDelete[d.reference.path] = d.reference;

      // لو فيه nested subcollections داخل كل مراجعة، احذفها أيضًا
      // (اختياري – عدّل الأسماء حسب مشروعك)
      for (final nestedName in ['comments', 'attachments']) {
        final nested = await d.reference.collection(nestedName).get();
        for (final nd in nested.docs) {
          refsToDelete[nd.reference.path] = nd.reference;
        }
      }
    }

    // 2c) أي subcollections أخرى معروفة مسبقًا – أضفها هنا صراحةً
    // مثال: إذا كان لديك "favorites" و"notifications" تحت users/{uid}
    // for (final name in ['favorites', 'notifications']) {
    //   final col = await userRef.collection(name).get();
    //   for (final d in col.docs) {
    //     refsToDelete[d.reference.path] = d.reference;
    //   }
    // }

    // 3) الحذف على دفعات (batch limit = 500)
    const chunkSize = 400;
    final refs = refsToDelete.values.toList();
    for (var i = 0; i < refs.length; i += chunkSize) {
      final batch = _firestore.batch();
      for (final ref in refs.skip(i).take(chunkSize)) {
        batch.delete(ref);
      }
      await batch.commit();
    }

    // 4) حذف وثيقة المستخدم نفسها
    await userRef.delete();

    // 5) Best effort: حذف الصورة من Supabase
    if (imageUrl != null && imageUrl.isNotEmpty) {
      try {
        await SupabaseService().deleteImageByUrl(imageUrl);
      } catch (e) {
        log('Skipping image deletion: $e');
      }
    }

    // 6) حذف حساب Firebase Auth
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

  Future<void> ensureUserDocument({required UserEntity user}) async {
    final ref = _firestore.collection('users').doc(user.uid);

    // نستخدم transaction لتفادي race condition لو أكتر من نداء اشتغل في نفس الوقت
    await _firestore.runTransaction((tx) async {
      final snap = await tx.get(ref);
      if (snap.exists) return; // موجود بالفعل — سيب role/job/phone كما هي

      tx.set(ref, {
        'uid': user.uid,
        'name': user.name,
        'email': user.email,
        'imageUrl': user.photoUrl,
        'createdAt': FieldValue.serverTimestamp(),
        'profileCompleted': false,
      });
    });
  }
}
