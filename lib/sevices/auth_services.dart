import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
 
 Future<User?> signInWithEmailPassword(String email, String password) async {
    try {
      final UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
      case 'user-not-found':
      throw 'No user found  for that email.';
      case 'Wrong-password':
      throw 'wrong  password provided';
      case 'user-disabled':
      throw 'This account has been disabled';
      default: 
      throw 'An error occured:${e.message}';



      }





}}

Future<User?> registerWithEmailPassword(
      String email, String password, String name) async {
    try {
      final UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (result.user != null) {
        await _firestore.collection('users').doc(result.user!.uid).set({
          'name': name,
          'email': email,
          'createdAt': FieldValue.serverTimestamp(),
                    'profileImageUrl': null, // Placeholder for profile image URL

        });
      }
      
      return result.user;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          throw 'Email already in use.';
        case 'weak-password':
          throw 'Password is too weak.';
        case 'invalid-email':
          throw 'Invalid email address.';
        default:
          throw 'An error occurred: ${e.message}';
      }
      
    }
  }
Future<void> updateUserProfile(
    String userId, {
    String? name,
    String? profileImageUrl,
  }) async {
    try {
      final updateData = <String, dynamic>{};
      
      if (name != null) updateData['name'] = name;
      if (profileImageUrl != null) updateData['profileImageUrl'] = profileImageUrl;

      await _firestore.collection('users').doc(userId).update(updateData);
    } catch (e) {
      print('Error updating user profile: $e');
      rethrow;
    }
  }


 Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'invalid-email':
          throw 'Invalid email address.';
        case 'user-not-found':
          throw 'No user found with this email.';
        case 'too-many-requests':
          throw 'Too many requests. Please try again later.';
        default:
          throw 'An error occurred: ${e.message}';
      }
    }
  }
  Future<void> signOut() async {
    await _auth.signOut();
  }

  Stream<User?> get authStateChanges => _auth.authStateChanges();
}

