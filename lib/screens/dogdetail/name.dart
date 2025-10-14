// dog_details_model.dart
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pawfect_app_dogcare/screens/dogdetail/birthday.dart';
import 'package:pawfect_app_dogcare/utils/colors.dart';
import 'package:pawfect_app_dogcare/utils/customtextfield.dart';
import 'package:pawfect_app_dogcare/utils/styles.dart';
 import 'package:http/http.dart' as http;
import 'package:pawfect_app_dogcare/widgets/bottom_nav/bottom_navigation.dart';

// dog_name_screen.dart
class DogNameScreen extends StatefulWidget {
  @override
  _DogNameScreenState createState() => _DogNameScreenState();
}

class _DogNameScreenState extends State<DogNameScreen> {
  final _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            backgroundColor: const Color(0xFFE6E1DD),

      body: Stack(
        children: [
          Container(
            width: double.infinity,
          height: double.infinity,
            decoration: BoxDecoration(
             gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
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
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Padding(
                      padding: const EdgeInsets.only(top: 16.0),
                      child: IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back),
                        color: Colors.black,
                        iconSize: 32,
                      ),
                    ),
                   const SizedBox(height: 40),
                
                    // Question Text
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: Text(
                        "What do you call your dog?!!!",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                    ),
                
                    const SizedBox(height: 20),
                    // CustomTextField(
                    //   controller: _nameController,
                    //   label: "Dog's Name",
                      
                    // ),
                
                    TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: 'Enter your dog\'s name',
                        labelText: 'Dog\'s Name',
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 28, 163, 41),
                          ),
                        ),
                        filled: true,
                        fillColor: const Color.fromARGB(255, 205, 189, 175),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 17.0,
                          horizontal: 26.0,
                        ),
                      ),
                    ),
                   const SizedBox(height: 20),
                
                    // Image Container
                    AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.white,
                            width: 2,
                          ),
                        ),
                        child: Image.asset(
                          "assets/Images/ddkc.jpg",
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(height: 40,),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: SizedBox(
                    width: double.infinity,
                        child:ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 28, 163, 41), // Set background color to green
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Set circular border radius
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40), // Adjust the height and width
                  ),
                  onPressed: () {
                    if (_nameController.text.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DogBirthdayScreen(
                            dogName: _nameController.text,
                          ),
                        ),
                      );
                    }
                  },
                  child: Text('Next',style: TextStyle(color: Colors.white,fontSize: 16, ),),
                ),
                
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

