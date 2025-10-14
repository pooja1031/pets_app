// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:pawfect_app_dogcare/model/models.dart';

// Future<void> saveDogData(Dog dog) async {
//   final user = FirebaseAuth.instance.currentUser;
//   if (user != null) {
//     try {
//       await FirebaseFirestore.instance.collection('userData').doc(user.uid).set(
//         dog.toMap(), // Convert the Dog model to a map for Firestore
//         SetOptions(merge: true), // Merge with existing data
//       );
//     } catch (e) {
//       print("Error saving dog data: $e");
//     }
//   }
// }
