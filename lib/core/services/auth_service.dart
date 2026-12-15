import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';

/// NOTE: call `GoogleSignIn.instance.initialize(serverClientId: ...)`
/// once in main() before runApp.
class AuthService {
  AuthService({
    required this.auth,
    required this.googleSignIn,
    required this.firestore,
  });

  final FirebaseAuth auth;
  final GoogleSignIn googleSignIn;
  final FirebaseFirestore firestore;

  static const usersCollection = 'users';
  
  Future<void> addData({
    required String collection,
    required String did,
    required dynamic data,
  }) async {
    await firestore.collection(collection).doc(did).set(data.toMap());
  }

  // ───────────────────────── Email & Password ─────────────────────────

  /// Create account for a normal user
  Future<void> createUserAccountWithEmailAndPassword({
    required UserModel user,
    required String email,
    required String password,
  }) async {
    final credential = await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final firebaseUser = credential.user!;

    try {
      await addData(
        collection: usersCollection,
        did: firebaseUser.uid,
        data: UserModel(
          id: firebaseUser.uid,
          name: user.name,
          role: user.role,
          phone: user.phone,
          imageUrl: user.imageUrl,
          createdAt: DateTime.now(),
        ),
      );
    } catch (e) {
      
      await _rollbackNewUser(firebaseUser);
      rethrow;
    }
  }

  /// Create account for a service provider
  Future<void> createServiceProviderAccountWithEmailAndPassword({
    required ServiceProviderModel provider,
    required String email,
    required String password,
  }) async {
    final credential = await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final firebaseUser = credential.user!;

    try {
      await addData(
        collection:usersCollection,
        did: firebaseUser.uid,
        data: provider.copyWith(
          id: firebaseUser.uid,role: AppRole.serviceProvider,
          createdAt: DateTime.now(),
        ),
      );
    } catch (_) {
      await _rollbackNewUser(firebaseUser);
      rethrow;
    }
  }

  /// Login with email and password
  Future<User> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final credential = await auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    return credential.user!;
  }

  // ───────────────────────────── Google ─────────────────────────────

  /// Create user account with Google
  Future<void> createUserAccountWithGoogle({UserModel? user}) async {
    final firebaseUser = await _createGoogleUser();
    if (!await InternetConnection().hasInternetAccess) {
      throw FirebaseAuthException(
        code: 'network-request-failed',
        message: 'لا يوجد اتصال بالإنترنت',
      );
    }

    try {
      await addData(
        collection: usersCollection,
        did: firebaseUser.uid,
        data: UserModel(
          role: user?.role ?? AppRole.user,
          id: firebaseUser.uid,
          name: (user?.name.isNotEmpty ?? false)
              ? user!.name
              : (firebaseUser.displayName ?? ''),
          phone: user?.phone,
          imageUrl: user?.imageUrl ?? firebaseUser.photoURL,
          createdAt: DateTime.now(),
        ),
      );
    } catch (_) {
      await _rollbackNewUser(firebaseUser);
      rethrow;
    }
  }

  /// Create service provider account with Google
  Future<void> createServiceProviderAccountWithGoogle({
    required ServiceProviderModel provider,
  }) async {
    final firebaseUser = await _createGoogleUser();
    if (!await InternetConnection().hasInternetAccess) {
      throw FirebaseAuthException(
        code: 'network-request-failed',
        message: 'لا يوجد اتصال بالإنترنت',
      );
    }

    try {
      await addData(
        collection: usersCollection,
        did: firebaseUser.uid,
        
        data: provider.copyWith(role: AppRole.serviceProvider,
          id: firebaseUser.uid,
          createdAt: DateTime.now(),
        ),
      );
    } catch (_) {
      await _rollbackNewUser(firebaseUser);
      rethrow;
    }
  }

  /// Login with Google (existing accounts only)
  Future<UserCredential> loginWithGoogle() async {
    final credential = await _signInWithGoogle();

    if (credential.additionalUserInfo?.isNewUser ?? false) {
      await _rollbackNewUser(credential.user!);
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'الحساب غير مسجل، اعمل حساب الأول',
      );
    }
    return credential;
  }

  // ───────────────────────────── Account ─────────────────────────────

  /// Delete the current account
  Future<void> deleteAccount() async {
    final user = auth.currentUser;
    if (user == null) {
      throw Failure(message: 'الحساب غير موجود');
    }
    await user.delete(); // may throw 'requires-recent-login'
    await googleSignIn.signOut();
  }

  /// Sign out from Firebase and Google
  Future<void> signOut() async {
    await Future.wait([auth.signOut(), googleSignIn.signOut()]);
  }

  // ───────────────────────────── Helpers ─────────────────────────────

  Future<UserCredential> _signInWithGoogle() async {
    if (!await InternetConnection().hasInternetAccess) {
      throw FirebaseAuthException(
        code: 'network-request-failed',
        message: 'لا يوجد اتصال بالإنترنت',
      );
    }

    try {
      final googleUser = await googleSignIn.authenticate();

      return await auth.signInWithCredential(
        GoogleAuthProvider.credential(
          idToken: googleUser.authentication.idToken,
        ),
      );
    } on GoogleSignInException catch (e) {
      debugPrint('Google error: ${e.code} - ${e.description}');

      final cancelled =
          e.code == GoogleSignInExceptionCode.canceled &&
          !(e.description?.contains('[16]') ?? false);

      throw FirebaseAuthException(
        code: cancelled ? 'google-sign-in-cancelled' : 'google-sign-in-failed',
        message: cancelled ? 'تم إلغاء تسجيل الدخول' : 'فشل تسجيل الدخول بجوجل',
      );
    }
  }

  /// Signs in with Google and makes sure the account is a new one.
  Future<User> _createGoogleUser() async {
    final credential = await _signInWithGoogle();

    if (!(credential.additionalUserInfo?.isNewUser ?? false)) {
      await signOut();
      throw FirebaseAuthException(
        code: 'email-already-in-use',
        message: 'حساب جوجل ده مسجل قبل كده',
      );
    }
    return credential.user!;
  }

  /// Deletes a just-created account. Never hides the original error.
  Future<void> _rollbackNewUser(User user) async {
    try {
      await user.delete();
      await signOut();
    } catch (e) {
      debugPrint('cleanup error: $e');
    }
  }
}
