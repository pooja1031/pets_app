// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:pawfect_app_dogcare/profile/edit.dart';

// class MyProfile extends StatefulWidget {
//   const MyProfile({super.key});

//   @override
//   State<MyProfile> createState() => _MyProfileState();
// }

// class _MyProfileState extends State<MyProfile> {
//   Future<Map<String, dynamic>> fetchUserData() async {
//     User? user = FirebaseAuth.instance.currentUser;
//     if (user != null) {
//       String userUid = user.uid;
//       DocumentSnapshot snapshot = await FirebaseFirestore.instance
//           .collection('userData')
//           .doc(userUid)
//           .get();

//       // Return the user data as a map
//       return snapshot.data() as Map<String, dynamic>;
//     } else {
//       // Handle the case where the user is not authenticated or data is not available
//       return {};
//     }
//   }


//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//              backgroundColor:    const Color.fromARGB(255, 205, 189, 175),
    
    
//         appBar: AppBar(
//           toolbarHeight: 80,
//           title: Padding(
//             padding: const EdgeInsets.only(left: 80),
//             child: Text('Profile',style: TextStyle(fontSize: 28),),
//           ),
          
//         ),
        
//         body: Container(
//            decoration:const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [
//                                            Color(0xFFE6E1DD),

//            // Color.fromARGB(255, 28, 163, 41),    // Ending color
//             Color.fromARGB(255, 200, 234, 203), // Starting color

//           ],
//         ),
//         ),
          
//           child: Padding(
//             padding: const EdgeInsets.only(top:10.0),
//             child: Column(
//               children: [
//                 CircleAvatar( // Circular avatar
//                   backgroundImage: AssetImage('assets/Images/mittu.jpeg'), // Provide your avatar image
//                 radius: 60,),
//                           SizedBox(height: 16), // Add some spacing between the avatar and the list
                  
//                 Expanded(
//                   child: FutureBuilder(
//                     future: fetchUserData(),
//                     builder: (context, snapshot) {
//                       if (snapshot.connectionState == ConnectionState.waiting) {
//                         // While data is loading, display a loading indicator or message
//                         return Center(
//                           child: CircularProgressIndicator(), // You can use any loading widget
//                         );
//                       } else if (snapshot.hasError) {
//                         // Handle any errors that occurred during data retrieval
//                         return Center(
//                           child: Text('Error loading user data.'),
//                         );
//                       } else {
//                         // Once data is loaded, you can access it from the snapshot
//                         Map<String, dynamic> userData =
//                             snapshot.data as Map<String, dynamic>;
//                         // Create a list of ListTile widgets to display the data
//                         List<Widget> listTiles = [
                         
//                           ListTile(
//                            leading: Icon(Icons.person,color: Colors.black,size: 25,),
//                             title: Text('Name:   ${userData['name']}',style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold),),
//                             trailing: IconButton(onPressed: (){ Navigator.of(context).push(
//                   MaterialPageRoute(builder: (context) =>  EditProfileScreen(currentDogName: '', currentName: '',)),
//                 );}, icon: Icon(Icons.edit)),
//                           ),
//                           Divider(),
//                           ListTile(
//                             leading: Icon(Icons.phone,color: Colors.black,size: 25,),
//                             title: Text('Mobile: ${userData['phoneNumber']}',style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold),),
//                           ),
//                           Divider(),
//                           ListTile(
//                             leading: Icon(Icons.pets,color: Colors.black,size: 25,),
//                             title: Text('Dog Name: ${userData['dogName']}',style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold),),
//                             trailing: IconButton(onPressed: (){
//                               Navigator.of(context).push(
//                   MaterialPageRoute(builder: (context) =>  EditProfileScreen(currentDogName: '', currentName: '',)),
//                 );
//                             }, icon: Icon(Icons.edit)),
//                           ),
//                           Divider(),
//                           ListTile(
//                             leading: Image.asset(
//                               'assets/Images/breed.png', 
//                               width: 34, 
//                               height: 34, 
//                             ),
//                             //Icon(Icons.pets_outlined),
//                             title: Text('Breed: ${userData['breed']}',style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold),),
//                           ),
//                           Divider(),
//                           ListTile(
//                             leading:Image.asset(
//                               'assets/Images/male.png', 
//                               width: 34, 
//                               height: 34, 
//                             ),
//                             // Icon(Icons.person),
//                             title: Text('Gender: ${userData['gender']}',style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold),),
//                           ),
//                           Divider(),
//                           ListTile(
//                             leading: Image.asset(
//                               'assets/Images/bone.png', 
//                               width: 34, 
//                               height: 34, 
//                             ),
//                             // Icon(Icons.cake),
//                             title: Text('Age: ${userData['age']}',style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold),),
//                           ),
//                           Divider(),
//                           // Add more ListTile widgets for other user data as needed
//                         ];
                
//                         // Create a ListView.builder to display the list of ListTiles
//                         return ListView.builder(
//                           itemCount: listTiles.length,
//                           itemBuilder: (context, index) {
//                             return listTiles[index];
//                           },
//                         );
//                       }
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
  
// }
//--------------------------------------------------------------------------------
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class ComprehensiveProfileScreen extends StatefulWidget {
//   const ComprehensiveProfileScreen({super.key});

//   @override
//   State<ComprehensiveProfileScreen> createState() => _ComprehensiveProfileScreenState();
// }

// class _ComprehensiveProfileScreenState extends State<ComprehensiveProfileScreen> {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final FirebaseAuth _auth = FirebaseAuth.instance;
  

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 236, 235, 234),
//       appBar: AppBar(
//         title: Text(
//           'Dog Profile',
//           style: GoogleFonts.libreBaskerville(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//             color: Colors.black,
//           ),
//         ),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.black),
//       ),
//       body: StreamBuilder<DocumentSnapshot>(
//         stream: _firestore.collection('users').doc(_auth.currentUser?.uid).snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.hasError) {
//             return Center(child: Text('Something went wrong: ${snapshot.error}'));
//           }

//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           final userData = snapshot.data?.data() as Map<String, dynamic>?;
//           final dogDetails = userData?['dogDetails'] as Map<String, dynamic>?;

//           return SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   // Profile Image
//                   Center(
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(100),
//                       child: Image.asset(
//                         'assets/Images/doghomeg.jpeg',
//                         width: 200,
//                         height: 200,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // User Details Card
//                   Card(
//                     elevation: 5,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildProfileRow('Username', userData?['username'] ?? 'Not provided'),
//                           const Divider(),
//                           _buildProfileRow('Email', _auth.currentUser?.email ?? 'Not available'),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   // Dog Details Card
//                   Card(
//                     elevation: 5,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildProfileRow('Dog Name', dogDetails?['name'] ?? 'Not provided'),
//                           const Divider(),
//                           _buildProfileRow('Age', dogDetails?['age']?.toStringAsFixed(2) ?? 'Not provided'),
//                           const Divider(),
//                           _buildProfileRow('Gender', dogDetails?['gender'] ?? 'Not provided'),
//                           const Divider(),
//                           _buildProfileRow('Breed', dogDetails?['breed'] ?? 'Not provided'),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   // Additional Details if available
                  
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildProfileRow(String label, String value) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: GoogleFonts.robotoCondensed(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: Colors.black87,
//           ),
//         ),
//         Text(
//           value,
//           style: GoogleFonts.robotoCondensed(
//             fontSize: 18,
//             color: Colors.black54,
//           ),
//         ),
//       ],
//     );
//   }
// }

// // Extension to capitalize first letter of a string
// extension StringExtension on String {
//   String capitalize() {
//     return "${this[0].toUpperCase()}${substring(1)}";
//   }
// }






import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pawfect_app_dogcare/screens/user/loginpage.dart';

class ComprehensiveProfileScreen extends StatefulWidget {
  const ComprehensiveProfileScreen({super.key});

  @override
  State<ComprehensiveProfileScreen> createState() => _ComprehensiveProfileScreenState();
}

class _ComprehensiveProfileScreenState extends State<ComprehensiveProfileScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Controllers for editing user and dog names
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dogNameController = TextEditingController();

  // Image picker
  final ImagePicker _picker = ImagePicker();
Future<void> _logout() async {
    try {
      // Show confirmation dialog
      bool? confirmLogout = await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            'Logout',
            style: GoogleFonts.libreBaskerville(
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to log out?',
            style: GoogleFonts.robotoCondensed(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                'Cancel',
                style: GoogleFonts.robotoCondensed(),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: Text(
                'Logout',
                style: GoogleFonts.robotoCondensed(color: Colors.white),
              ),
            ),
          ],
        ),
      );

      // Proceed with logout if confirmed
      if (confirmLogout == true) {
        // Sign out from Firebase Authentication
        await _auth.signOut();
         Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => LoginScreen()), 
          (Route<dynamic> route) => false,
        );
      }
    } catch (e) {
      // Show error if logout fails
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Logout failed: $e',
            style: GoogleFonts.robotoCondensed(),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  // Function to pick and upload profile image
  Future<void> _pickAndUploadImage() async {
    try {
      // Pick image from gallery
      final pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1000,
        maxHeight: 1000,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        // Create a reference to the location you want to store the file
        final user = _auth.currentUser;
        if (user == null) return;

        final storageRef = _storage
            .ref()
            .child('profile_images')
            .child('${user.uid}_profile.jpg');

        // Upload the file
        await storageRef.putFile(File(pickedFile.path));

        // Get the download URL
        final downloadURL = await storageRef.getDownloadURL();

        // Update Firestore with the new image URL
        await _firestore
            .collection('users')
            .doc(user.uid)
            .update({'profileImageUrl': downloadURL});

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Profile image updated successfully!',
              style: GoogleFonts.robotoCondensed(),
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to update profile image: $e',
            style: GoogleFonts.robotoCondensed(),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // Function to show edit dialog for name
  void _showEditDialog(Map<String, dynamic>? userData) {
    // Pre-fill controllers with existing data
    _nameController.text = userData?['name'] ?? '';
    final dogDetails = userData?['dogDetails'] ?? {};
    _dogNameController.text = dogDetails['name'] ?? '';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Edit Profile',
          style: GoogleFonts.libreBaskerville(
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // User Name Editing
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Your Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Dog Name Editing
            TextField(
              controller: _dogNameController,
              decoration: InputDecoration(
                labelText: 'Dog Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => _updateProfile(),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // Function to update profile in Firestore
  void _updateProfile() async {
    try {
      // Validate input
      final userName = _nameController.text.trim();
      final dogName = _dogNameController.text.trim();

      if (userName.isEmpty || dogName.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Please fill in both names',
              style: GoogleFonts.robotoCondensed(),
            ),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Prepare updated data
      final updateData = {
        'name': userName,
        'dogDetails': {
          'name': dogName,
        }
      };

      // Update Firestore document
      await _firestore
          .collection('users')
          .doc(_auth.currentUser?.uid)
          .update(updateData);

      // Close the dialog
      Navigator.of(context).pop();

      // Show success snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Profile updated successfully!',
            style: GoogleFonts.robotoCondensed(),
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      // Show error snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to update profile: $e',
            style: GoogleFonts.robotoCondensed(),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // Widget to build profile image with edit option
  Widget _buildProfileImage(String? imageUrl) {
    return Center(
      child: Stack(
        children: [
          // Profile Image
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: imageUrl != null && imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        'assets/Images/doghomeg.jpeg', // Fallback image
                        width: 200,
                        height: 200,
                        fit: BoxFit.cover,
                      );
                    },
                  )
                : Image.asset(
                    'assets/Images/doghomeg.jpeg', // Default image
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
          ),
          // Edit Image Button
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(Icons.edit, color: Colors.black),
                onPressed: _pickAndUploadImage,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 236, 235, 234),
      appBar: AppBar(
        title: Text(
          'Profile',
          style: GoogleFonts.libreBaskerville(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: _firestore.collection('users').doc(_auth.currentUser?.uid).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Something went wrong: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final userData = snapshot.data?.data() as Map<String, dynamic>?;
          final dogDetails = userData?['dogDetails'] as Map<String, dynamic>?;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Profile Image with Edit Option
                  _buildProfileImage(userData?['profileImageUrl']),

                  const SizedBox(height: 20),

                  // User Details Card with Edit Button
                  Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Username',
                                style: GoogleFonts.robotoCondensed(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.edit, size: 20),
                                onPressed: () => _showEditDialog(userData),
                              ),
                            ],
                          ),
                          Text(
                            userData?['name'] ?? 'Not provided',
                            style: GoogleFonts.robotoCondensed(
                              fontSize: 18,
                              color: Colors.black54,
                            ),
                          ),
                          const Divider(),
                          _buildProfileRow('Email', _auth.currentUser?.email ?? 'Not available'),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Dog Details Card
                  // Card(
                  //   elevation: 5,
                  //   shape: RoundedRectangleBorder(
                  //     borderRadius: BorderRadius.circular(15),
                  //   ),
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(16.0),
                  //     child: Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       children: [
                  //         Row(
                  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //           children: [
                  //             Text(
                  //               'Dog Name',
                  //               style: GoogleFonts.robotoCondensed(
                  //                 fontSize: 18,
                  //                 fontWeight: FontWeight.bold,
                  //                 color: Colors.black87,
                  //               ),
                  //             ),
                  //             IconButton(
                  //               icon: const Icon(Icons.edit, size: 20),
                  //               onPressed: () => _showEditDialog(userData),
                  //             ),
                  //           ],
                  //         ),
                  //         Text(
                  //           dogDetails?['name'] ?? 'Not provided',
                  //           style: GoogleFonts.robotoCondensed(
                  //             fontSize: 18,
                  //             color: Colors.black54,
                  //           ),
                  //         ),
                  //         const Divider(),
                  //         _buildProfileRow('Age', dogDetails?['age']?.toStringAsFixed(2) ?? 'Not provided'),
                  //         const Divider(),
                  //         _buildProfileRow('Gender', dogDetails?['gender'] ?? 'Not provided'),
                  //         const Divider(),
                  //         _buildProfileRow('Breed', dogDetails?['breed'] ?? 'Not provided'),
                  //       ],
                  //     ),
                  //   ),
                  // ),

  Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                    Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Dog Name',
                                style: GoogleFonts.robotoCondensed(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.edit, size: 20),
                                onPressed: () => _showEditDialog(userData),
                              ),
                            ],
                          ),
                          Text(
                            dogDetails?['name'] ?? 'Not provided',
                            style: GoogleFonts.robotoCondensed(
                              fontSize: 18,
                              color: Colors.black54,
                            ),
                          ),
                          const Divider(),
                          
                          _buildProfileRow('Age', dogDetails?['age']?.toStringAsFixed(2) ?? 'Not provided'),
                          const Divider(),
                          _buildProfileRow('Gender', dogDetails?['gender'] ?? 'Not provided'),
                          const Divider(),
                          _buildProfileRow('Breed', dogDetails?['breed'] ?? 'Not provided'),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.robotoCondensed(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.robotoCondensed(
            fontSize: 18,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    // Dispose controllers to prevent memory leaks
    _nameController.dispose();
    _dogNameController.dispose();
    super.dispose();
  }
}