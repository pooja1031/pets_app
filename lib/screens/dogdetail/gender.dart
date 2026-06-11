// dog_gender_screen.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pawfect_app_dogcare/model/models.dart';
import 'package:pawfect_app_dogcare/screens/dogdetail/name.dart';
import 'package:pawfect_app_dogcare/utils/colors.dart';
import 'package:pawfect_app_dogcare/utils/styles.dart';
import 'package:pawfect_app_dogcare/widgets/bottom_nav/bottom_navigation.dart';
import 'package:pawfect_app_dogcare/widgets/bottom_nav/mainpage.dart';

class DogGenderScreen extends StatefulWidget {
  final String dogName;
  final DateTime dateOfBirth;
  final double age;
  final String breed;

  const DogGenderScreen({
    required this.dogName,
    required this.dateOfBirth,
    required this.age,
    required this.breed,
  });

  @override
  _DogGenderScreenState createState() => _DogGenderScreenState();
}

class _DogGenderScreenState extends State<DogGenderScreen> {
  String? selectedGender;

  Future<void> _saveDogDetails() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final dogDetails = DogDetails(
        name: widget.dogName,
        dateOfBirth: widget.dateOfBirth,
        breed: widget.breed,
        gender: selectedGender!,
        age: widget.age,
      );

      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'dogDetails': dogDetails.toMap(),
      }, SetOptions(merge: true));

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => ScreenMainPage()),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save dog details')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFE6E1DD),
                  Color.fromARGB(255, 200, 234, 203),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "What's ${widget.dogName}'s gender?",
                    style: AppStyles.titleStyle,
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildGenderCard('Male', Icons.male),
                      _buildGenderCard('Female', Icons.female),
                    ],
                  ),
                  Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                            255, 28, 163, 41), // Set background color to green
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              10), // Set circular border radius
                        ),
                        padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 40), // Adjust the height and width
                      ),
                      onPressed:
                          selectedGender == null ? null : _saveDogDetails,
                      child: Text('Finish'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenderCard(String gender, IconData icon) {
    final isSelected = selectedGender == gender;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedGender = gender;
        });
      },
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.buttonColor : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: AppColors.buttonColor,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 50,
              color: isSelected ? Colors.white : AppColors.buttonColor,
            ),
            SizedBox(height: 10),
            Text(
              gender,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.buttonColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
