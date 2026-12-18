import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  Future<User?> signInWithGoogle() async {
    final account = await GoogleSignIn.instance.authenticate();
    final cred = GoogleAuthProvider.credential(
      idToken: account.authentication.idToken,
    );
    final result = await FirebaseAuth.instance.signInWithCredential(cred);
    return result.user;
  }

  User? get currentUser => FirebaseAuth.instance.currentUser;
}
