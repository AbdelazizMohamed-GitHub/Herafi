import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';

class AuthService {
  AuthService({
    required this.auth,
    required this.googleSignIn,
    required this.firestore,
  });

  final FirebaseAuth auth;
  final GoogleSignIn googleSignIn;
  final FirebaseFirestore firestore;

  late UserCredential credential;
  Future<void> addData({
    required String collection,
    required String did,
    required dynamic data,
  }) async {
    await firestore.collection(collection).doc(did).set(data.toMap());
  }

/// Create account for a normal user
Future<void> createUserAccountWithEmailAndPassword({
  required UserModel user,
  required String email,
  required String password,
}) async {
  UserCredential? credential;

  try {
    credential = await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final uid = credential.user!.uid;

    await addData(
      collection: 'users',
      did: uid,
      data: UserModel(
        id: uid,
        name: user.name,
        phone: user.phone,
        imageUrl: user.imageUrl,
        createdAt: DateTime.now(),
      ),
    );
  } on FirebaseAuthException {
    // email-already-in-use وباقي أخطاء الـ auth: ارميها زي ما هي
    rethrow;
  } catch (_) {
    // فشل حفظ البيانات بعد إنشاء الحساب: امسح الحساب عشان ماينفعش يفضل يتيم
    await credential?.user?.delete();
    rethrow;
  }
}
    

  /// Create account for a service provider
 /// Create account for a service provider
Future<void> createServiceProviderAccountWithEmailAndPassword({
  required ServiceProviderModel provider,
  required String email,
  required String password,
}) async {
  UserCredential? credential;

  try {
    credential = await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final uid = credential.user!.uid;

    await addData(
      collection: 'service_providers',
      did: uid,
      data: provider
          .copyWith(
            id: uid,
            createdAt: DateTime.now(),
          )
          ,
    );
  } on FirebaseAuthException {
    // email-already-in-use وباقي أخطاء الـ auth
    rethrow;
  } catch (_) {
    // فشل حفظ البيانات: امسح الحساب عشان مايفضلش يتيم
    await credential?.user?.delete();
    rethrow;
  }
}

/// Create service provider account with Google
Future<void> createServiceProviderAccountWithGoogle({
  required ServiceProviderModel provider,
}) async {
  UserCredential? credential;

  try {
    // 1) Google sign in
    final googleUser = await googleSignIn.authenticate();
    final googleAuth = googleUser.authentication;

    final authCredential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    // 2) Firebase sign in
    credential = await auth.signInWithCredential(authCredential);

    // 3) لو الحساب موجود قبل كده ماتكتبش فوق بياناته
    final isNewUser = credential.additionalUserInfo?.isNewUser ?? false;
    if (!isNewUser) {
      await signOut();
      throw FirebaseAuthException(
        code: 'email-already-in-use',
        message: 'This Google account is already registered.',
      );
    }

    // 4) حفظ بيانات الحرفي
    final firebaseUser = credential.user!;
    final uid = firebaseUser.uid;

    await addData(
      collection: 'service_providers',
      did: uid,
      data: provider
          .copyWith(
            id: uid,
            name: provider.name.isNotEmpty
                ? provider.name
                : (firebaseUser.displayName ?? ''),
            createdAt: DateTime.now(),
          )
          ,
    );
  } on GoogleSignInException catch (e) {
    if (e.code == GoogleSignInExceptionCode.canceled) {
      throw FirebaseAuthException(
        code: 'google-sign-in-cancelled',
        message: 'Google sign in was cancelled',
      );
    }
    rethrow;
  } on FirebaseAuthException {
    rethrow;
  } catch (_) {
    // فشل الحفظ: امسح الحساب الجديد بس (isNewUser) وسجّل خروج
    if (credential?.additionalUserInfo?.isNewUser ?? false) {
      await credential?.user?.delete();
    }
    await signOut();
    rethrow;
  }
}


/// Create user account with Google
Future<void> createUserAccountWithGoogle({UserModel? user}) async {
  UserCredential? credential;

  try {
    // 1) Google sign in
    final googleUser = await googleSignIn.authenticate();
    final googleAuth = googleUser.authentication;

    final authCredential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    // 2) Firebase sign in
    credential = await auth.signInWithCredential(authCredential);

    // 3) لو الحساب موجود قبل كده ماتكتبش فوق بياناته
    final isNewUser = credential.additionalUserInfo?.isNewUser ?? false;
    if (!isNewUser) {
      await signOut();
      throw FirebaseAuthException(
        code: 'email-already-in-use',
        message: 'This Google account is already registered.',
      );
    }

    // 4) حفظ بيانات اليوزر
    final firebaseUser = credential.user!;
    final uid = firebaseUser.uid;

    await addData(
      collection: 'users',
      did: uid,
      data: UserModel(
        id: uid,
        name: (user?.name.isNotEmpty ?? false)
            ? user!.name
            : (firebaseUser.displayName ?? ''),
        phone: user?.phone,
        imageUrl: user?.imageUrl ?? firebaseUser.photoURL,
        createdAt: DateTime.now(),
      ),
    );
  } on GoogleSignInException catch (e) {
    if (e.code == GoogleSignInExceptionCode.canceled) {
      throw FirebaseAuthException(
        code: 'google-sign-in-cancelled',
        message: 'Google sign in was cancelled',
      );
    }
    rethrow;
  } on FirebaseAuthException {
    rethrow;
  } catch (_) {
    // فشل الحفظ: امسح الحساب الجديد بس وسجّل خروج
    if (credential?.additionalUserInfo?.isNewUser ?? false) {
      await credential?.user?.delete();
    }
    await signOut();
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

  /// Login with Google.
  /// Returns UserCredential so you can check
  /// `credential.additionalUserInfo?.isNewUser` (first time or not).
  
  /// Login with Google
Future<UserCredential> loginWithGoogle() async {
  try {
    final googleUser = await googleSignIn.authenticate();
    final googleAuth = googleUser.authentication; // sync, مفيش await

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    return await auth.signInWithCredential(credential);
  } on GoogleSignInException catch (e) {
    if (e.code == GoogleSignInExceptionCode.canceled) {
      throw FirebaseAuthException(
        code: 'google-sign-in-cancelled',
        message: 'Google sign in was cancelled',
      );
    }
    rethrow;
  }
}
   
  /// Check if an account exists for this email

  /// Delete the current account
  Future<void> deleteAccount() async {
    final user = auth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'No user is signed in',
      );
    }
    await user.delete(); // may throw 'requires-recent-login'
    await googleSignIn.signOut();
  }

  /// Sign out from Firebase and Google
  Future<void> signOut() async {
    await Future.wait([auth.signOut(), googleSignIn.signOut()]);
  }

 
}
