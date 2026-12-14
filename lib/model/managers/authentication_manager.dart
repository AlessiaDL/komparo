import 'package:firebase_auth/firebase_auth.dart';


class AuthenticationManager {
  final _firebaseAuth = FirebaseAuth.instance;
  User? get currentUser => _firebaseAuth.currentUser;

  AuthenticationManager._internal();
  static final AuthenticationManager _instance = AuthenticationManager._internal();
  factory AuthenticationManager() => _instance;

  Future<void> signInAsGuest() => _firebaseAuth.signInAnonymously();
  bool get isGuest => currentUser?.isAnonymous ?? true;

  Stream<User?> authStateChanges() => _firebaseAuth.authStateChanges();




  Future<User?> signInWithEmailAndPassword(
      String email, String password) async {
    final authResult = await _firebaseAuth.signInWithEmailAndPassword(
        email: email, password: password);

    return authResult.user;
  }



  Future<User?> createUserWithEmailAndPassword(
      String email, String password) async {
    final authResult = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email, password: password);

    return authResult.user;
  }


  Future<User?> signInWithGoogle() async {
    final googleProvider = GoogleAuthProvider();
      final result=await _firebaseAuth.signInWithPopup(googleProvider);
      return result.user;
    }

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}

