import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  AuthService({
    FirebaseAuth? auth,
    GoogleSignIn? googleSignIn,
  }) : _auth = auth ?? FirebaseAuth.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;
  Future<void>? _googleSignInInitialization;

  Future<void> _initializeGoogleSignIn() =>
      _googleSignInInitialization ??= _googleSignIn.initialize();

  Future<UserCredential> signInWithGoogle() async {
    await _initializeGoogleSignIn();

    final account = await _googleSignIn.authenticate(
      scopeHint: const ['email'],
    );
    final authentication = account.authentication;
    final idToken = authentication.idToken;
    if (idToken == null) {
      throw FirebaseAuthException(
        code: 'invalid-credential',
        message: 'Google did not return an ID token.',
      );
    }

    final authorization = await account.authorizationClient.authorizeScopes(
      const ['email'],
    );
    final credential = GoogleAuthProvider.credential(
      idToken: idToken,
      accessToken: authorization.accessToken,
    );

    return _auth.signInWithCredential(credential);
  }

  Future<void> signOut() async {
    await _initializeGoogleSignIn();
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw StateError('لا يوجد مستخدم مسجل');
    }

    try {
      await user.delete();
    } on FirebaseAuthException catch (e) {
      if (e.code != 'requires-recent-login') rethrow;

      await _initializeGoogleSignIn();
      final account = await _googleSignIn.authenticate(
        scopeHint: const ['email'],
      );
      final authentication = account.authentication;
      final idToken = authentication.idToken;
      if (idToken == null) {
        throw FirebaseAuthException(
          code: 'invalid-credential',
          message: 'Google did not return an ID token.',
        );
      }
      final authorization = await account.authorizationClient.authorizeScopes(
        const ['email'],
      );
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
        accessToken: authorization.accessToken,
      );
      await user.reauthenticateWithCredential(credential);
      await user.delete();
    } finally {
      await _initializeGoogleSignIn();
      await _googleSignIn.signOut();
      await _auth.signOut();
    }
  }
}
