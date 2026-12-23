import 'package:firebase_auth/firebase_auth.dart';
import '../main.dart';

class AuthService {
  Future<void> login(String email, String password) async {
    if (!firebaseReady) {
      throw Exception('Firebase is not connected yet.');
    }

    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> logout() async {
    if (!firebaseReady) return;

    await FirebaseAuth.instance.signOut();
  }
}