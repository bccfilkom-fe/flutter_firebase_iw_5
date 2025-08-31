import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign in dengan email and password
  // Future<UserCredential> signInWithEmailAndPassword(
  //   String email,
  //   String password,
  // ) async {
  //   // TODO: implement signin
  // }

  // Create user with email and password
  // Future<UserCredential> createUserWithEmailAndPassword(
  //   String email,
  //   String password,
  // ) async {
  //  //TODO: implement signup
  // }

  // Sign out
  Future<void> signOut() async {
    //TODO: implement signout
  }

  // Get user-friendly error messages
  String _getErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'Email tidak terdaftar.';
      case 'wrong-password':
        return 'Password salah.';
      case 'email-already-in-use':
        return 'Email sudah digunakan.';
      case 'weak-password':
        return 'Password terlalu lemah (minimal 6 karakter).';
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Coba lagi nanti.';
      default:
        return 'Terjadi kesalahan: $code';
    }
  }
}
