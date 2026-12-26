import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:elbalad_app/core/app/failure/app_failure.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/model/user_model.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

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
    required Map<String, dynamic> data,
  }) async {
    await firestore.collection(collection).doc(did).set(data);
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
        ).toMap(),
      );
    } catch (_) {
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
        collection: usersCollection,
        did: firebaseUser.uid,
        data: provider
            .copyWith(
              id: firebaseUser.uid,
              role: AccountType.provider,
              createdAt: DateTime.now(),
            )
            .toMap(),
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

    try {
      await addData(
        collection: usersCollection,
        did: firebaseUser.uid,
        data: UserModel(
          role: user?.role ?? AccountType.client,
          id: firebaseUser.uid,
          name: (user?.name.isNotEmpty ?? false)
              ? user!.name
              : (firebaseUser.displayName ?? ''),
          phone: user?.phone,
          imageUrl: user?.imageUrl ?? firebaseUser.photoURL,
          createdAt: DateTime.now(),
        ).toMap(),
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

    try {
      await addData(
        collection: usersCollection,
        did: firebaseUser.uid,
        data: provider
            .copyWith(
              id: firebaseUser.uid,
              role: AccountType.provider,
              createdAt: DateTime.now(),
              imageUrl: firebaseUser.photoURL ?? '',
            )
            .toMap(),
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

  /// Delete the current account and its Firestore document.
  ///
  /// Pass [reauthCredential] (email/password or Google credential) so we
  /// re-authenticate BEFORE deleting any data. This avoids ending up with
  /// the document deleted but the account still alive
  /// (`requires-recent-login`).
  Future<void> deleteAccount({AuthCredential? reauthCredential}) async {
    final user = auth.currentUser;
    if (user == null) {
      throw AppFailure(message: 'الحساب غير موجود');
    }

    if (reauthCredential != null) {
      await user.reauthenticateWithCredential(reauthCredential);
    }

    // Delete the data while still signed in (Firestore rules need auth.uid)
    await firestore.collection(usersCollection).doc(user.uid).delete();
    await user.delete();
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

  Future<bool> userDocExists(String uid) async {
    final doc = await firestore.collection(usersCollection).doc(uid).get();
    return doc.exists;
  }
}
