import 'package:firebase_auth/firebase_auth.dart';
import 'package:komparo/model/support/log_in_result.dart';


class AuthenticationManager {
  final _firebaseAuth = FirebaseAuth.instance;
  User? get currentUser => _firebaseAuth.currentUser;

  AuthenticationManager._internal();
  static final AuthenticationManager _instance = AuthenticationManager._internal();
  factory AuthenticationManager() => _instance;

  Future<LogInResult> signInAsGuest() =>
      _run(() => _firebaseAuth.signInAnonymously());
  bool get isGuest => currentUser?.isAnonymous ?? true;

  Stream<User?> authStateChanges() => _firebaseAuth.authStateChanges();

  Stream<User?> userChanges() => _firebaseAuth.userChanges();

  String get username {
    final user = currentUser;
    if (user == null || user.isAnonymous) return 'Ospite';
    final displayName = user.displayName;
    if (displayName != null && displayName.isNotEmpty) return displayName;
    return (user.email ?? '').split('@').first;
  }

  String? get photoUrl{
    final user = currentUser;
    if(user==null) return null;
    for( final provider in user.providerData){
      if (provider.photoURL!=null) return provider.photoURL;
    }
    return null;
  }

  String? get email{
    final user=currentUser;
    if (user == null || user.isAnonymous) return null;
    final email=user.email;
    if (email != null && email.isNotEmpty) return email;
    return null;
  }

  bool get isGoogleConnected {
    final user = currentUser;
    if (user == null) return false;
    for (final provider in user.providerData) {
      if (provider.providerId == 'google.com') return true;
    }
    return false;
  }




  Future<LogInResult> signInWithEmailAndPassword(
      String email, String password) =>
      _run(() => _firebaseAuth.signInWithEmailAndPassword(
          email: email, password: password));

  Future<LogInResult> createUserWithEmailAndPassword(
      String username, String email, String password) =>
      _run(() async {
        final authResult = await _firebaseAuth.createUserWithEmailAndPassword(
            email: email, password: password);
        final user = authResult.user;
        await user?.updateDisplayName(username);
        await user?.reload();
      });

  Future<LogInResult> signInWithGoogle() =>
      _run(() => _firebaseAuth.signInWithProvider(GoogleAuthProvider()));

  Future<LogInResult> connectGoogle() => _run(() async {
        try {
          await currentUser!.linkWithProvider(GoogleAuthProvider());
        } on FirebaseAuthException catch (e) {
          final credential = e.credential;
          if (e.code != 'credential-already-in-use' ||
              !isGuest ||
              credential == null) {
            rethrow;
          }
          await _firebaseAuth.signInWithCredential(credential);
        }
      });

  Future<LogInResult> _run(Future<void> Function() action) async {
    try {
      await action();
      return LogInResult.logged;
    } on FirebaseAuthException catch (e) {
      return _resultFromCode(e.code);
    } catch (er) {
      return LogInResult.errorUnknown;
    }
  }

  Future<LogInResult> resetPassword(String email) =>
      _run(() => _firebaseAuth.sendPasswordResetEmail(email: email));

  LogInResult _resultFromCode(String code) => switch (code) {
        'invalid-credential' ||
        'wrong-password' ||
        'user-not-found' =>
          LogInResult.errorWrongCredentials,
        'email-already-in-use' => LogInResult.errorEmailAlreadyInUse,
        'credential-already-in-use' => LogInResult.errorCredentialAlreadyInUse,
        'weak-password' => LogInResult.errorWeakPassword,
        'invalid-email' => LogInResult.errorInvalidEmail,
        'network-request-failed' => LogInResult.errorNetwork,
        'too-many-requests' => LogInResult.errorTooManyRequests,
        _ => LogInResult.errorUnknown,
      };

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}

