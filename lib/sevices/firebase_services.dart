// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class FirebaseService {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   Future<void> saveDogDetails({
//     required String userId,
//     required String name,
//     required String email,
//     required String dogName,
//     required String dogBreed,
//     required String dogGender,
//     required int dogAge,
//   }) async {
//     final userDoc = _firestore.collection('users').doc(userId);

//     try {
//       await userDoc.set({
//         'name': name,
//         'email': email,
//         'dogName': dogName,
//         'dogBreed': dogBreed,
//         'dogGender': dogGender,
//         'dogAge': dogAge,
//       }, SetOptions(merge: true)); // Merge ensures only new fields are added if existing.
//       print("Data saved successfully!");
//     } catch (e) {
//       print("Error saving data: $e");
//     }
//   }

//   Future<Map<String, dynamic>?> getDogDetails(String userId) async {
//     final userDoc = _firestore.collection('users').doc(userId);

//     try {
//       final docSnapshot = await userDoc.get();

//       if (docSnapshot.exists) {
//         return docSnapshot.data();
//       } else {
//         print("User document does not exist!");
//         return null;
//       }
//     } catch (e) {
//       print("Error fetching data: $e");
//       return null;
//     }
//   }
// }
