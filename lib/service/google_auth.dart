import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Access the singleton instance
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  // Method to Sign In using Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      await _googleSignIn.initialize();

      // 1. Trigger the Google Authentication flow
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
      
      // if (googleUser == null) return null;

      // final GoogleSignInClientAuthorization authorization = await googleUser
      //     .authorizationClient
      //     .authorizeScopes(['email']);

      // 2.In v7.2.0, Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // 3. Create a new credential for Firebase
      final AuthCredential credential = GoogleAuthProvider.credential(
        // accessToken: googleAuth.accessToken,
        // accessToken: authorization.accessToken,
        idToken: googleAuth.idToken,
        // idToken: authorization.idToken,
       
      );

      // 4. Sign in to Firebase with the Google credential
      return await _auth.signInWithCredential(credential);
    } catch (e) {
      // return null;
      rethrow; // Let the controller catch and show the error
    }
  }

  Future<void> updateDisplayName(String newName) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        // This is the actual Firebase command
        await user.updateDisplayName(newName);
        // Important: Reload the user to sync local data with Firebase server
        await user.reload();
      }
    } catch (e) {
      throw Exception("Failed to update name: $e");
    }
  }

  // Method to Sign Out
  Future<void> signOut() async {
    try {
      // It's best to sign out from both Google and Firebase
      // so the user can pick a different account next time.
      await _googleSignIn.signOut();
      await _auth.signOut();
      print("User Signed Out");
    } catch (e) {
      print("Error during Sign-Out: $e");
    }
  }
}
