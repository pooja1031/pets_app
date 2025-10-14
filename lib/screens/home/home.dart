import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:pawfect_app_dogcare/foods/foods.dart';
import 'package:pawfect_app_dogcare/profile/about.dart';
import 'package:pawfect_app_dogcare/profile/drawer.dart';
import 'package:pawfect_app_dogcare/profile/profile.dart';
import 'package:pawfect_app_dogcare/sleep/sleep.dart';
import 'package:pawfect_app_dogcare/utils/colors.dart';
import 'package:pawfect_app_dogcare/utils/styles.dart';
import 'package:pawfect_app_dogcare/vaccination_ages/vaccination_ages.dart';
import 'package:pawfect_app_dogcare/vaccines/vaccines.dart';

class ScreenHome extends StatefulWidget {
  const ScreenHome({super.key});

  @override
  State<ScreenHome> createState() => _ScreenHomeState();
}

class _ScreenHomeState extends State<ScreenHome> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Stream<DocumentSnapshot>? _userStream;

  @override
  void initState() {
    super.initState();
    final user = _auth.currentUser;
    if (user != null) {
      _userStream = _firestore.collection('users').doc(user.uid).snapshots();
    }
  }
 void gotoprofilepage(){
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (context)=>ComprehensiveProfileScreen()));
  }

void gotoaboutus(){
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (context)=>MyAbout()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:   Colors.white,
            // backgroundColor:   const Color.fromARGB(192, 3, 37, 2),

      appBar: AppBar(
  toolbarHeight: 60,
  backgroundColor: Colors.transparent, // Makes the AppBar transparent
  elevation: 0, // Removes the shadow
  title: Padding(
    padding: const EdgeInsets.only(left: 60.0),
    child: Text(
      "PawFect",
      style: GoogleFonts.libreBaskerville(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color:Colors.black, // Adjust text color as needed
      ),
    ),                
  ),
  actions: [
    
    Padding(
      padding: EdgeInsets.only(right: 16.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25), // Circular shape
        child: Image.asset(
          'assets/Images/smile.png', // Make sure to add this path in your pubspec.yaml
          width: 40,
          height: 40,
          fit: BoxFit.cover,
        ),
      ),
    ),
  ],
  
),
        drawer: myDrawer(onaboutTap: gotoaboutus, onprofileTap: gotoprofilepage, ),

      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            StreamBuilder<DocumentSnapshot>(
              stream: _userStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text('Something went wrong'));
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final userData = snapshot.data?.data() as Map<String, dynamic>?;
                final dogDetails = userData?['dogDetails'] as Map<String, dynamic>?;

                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10.0, bottom: 0),
                      child: Container(
                        decoration:  BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              // Color.fromARGB(255, 119, 46, 19),
                              // Color.fromARGB(255, 183, 73, 33),
                              //                               Color.fromARGB(255, 115, 37, 9),



                              //                                                                                                           Color.fromARGB(255, 218, 135, 104),
                              //                                                                                                                                                                       //  Color.fromARGB(255, 124, 202, 101),
Color.fromARGB(255, 218, 135, 104),
Color.fromARGB(255, 204, 147, 127),
Color.fromARGB(255, 204, 147, 127),
Color.fromARGB(255, 204, 147, 127),
Color.fromARGB(255, 204, 147, 127),
Color.fromARGB(255, 204, 147, 127),

//  Color.fromARGB(255, 223, 203, 186),
//   Color.fromARGB(255, 212, 184, 160),
//   Color.fromARGB(255, 212, 184, 160),
//   Color.fromARGB(255, 212, 184, 160),
//   Color.fromARGB(255, 212, 184, 160),

                Color.fromARGB(255, 189, 220, 190),
                const Color.fromARGB(255, 184, 227, 186),
                            ],
                          ),
                          boxShadow: [
      BoxShadow(
        color: Colors.black26,
        offset: Offset(0, 4), // Shadow slightly below the container
        blurRadius: 10.0,
        spreadRadius: 2.0, // Creates a popup/raised effect
      ),
    ],
    border: Border.all(
      color: Colors.black,
      width: 2.0
    ),      borderRadius: BorderRadius.circular(12),

                        ),
                        transform: Matrix4.translationValues(0, -4, 0), // Slightly lifts the container
  height: 210,
  width: 330,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 130, top: 50),
                              child: Row(
                                children: [
                                  Text(
                                    "Name: ",
                                    style: GoogleFonts.robotoCondensed(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    dogDetails?['name'] ?? 'Add your dog',
                                    style: GoogleFonts.robotoCondensed(
                                      color: Colors.white,
                                      fontSize: 20,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 30, left: 130),
                              child: Row(
                                children: [
                                  Text(
                                    "Age: ",
                                    style: GoogleFonts.robotoCondensed(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
  dogDetails?['age']?.toStringAsFixed(2) ?? '-',
  style: GoogleFonts.robotoCondensed(
                                      color: Colors.white,
    fontSize: 20,
  ),
)
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 130),
                              child: Row(
                                children: [
                                  Text(
                                    "Gender: ",
                                    style: GoogleFonts.robotoCondensed(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    dogDetails?['gender'] ?? '-',
                                    style: GoogleFonts.robotoCondensed(
                                      color: Colors.white,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 130),
                              child: Row(
                                children: [
                                  Text(
                                    "Breed: ",
                                    style: GoogleFonts.robotoCondensed(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    dogDetails?['breed'] ?? '-',
                                    style: GoogleFonts.robotoCondensed(
                                      color: Colors.white,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
  top: 0,
  left: 0,
  child: ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: SizedBox.fromSize(
      size: const Size.fromRadius(80),
      child: Lottie.asset(
        'animations/dog.json', // Replace with your actual Lottie file path
        width: 150,
        height: 150,
        fit: BoxFit.cover,
      ),
    ),
  ),
),
                  ],
                );
              },
            ),
            const SizedBox(
              height: 10,
            ),
            //  Padding(
            //   padding: EdgeInsets.only(left: 30.0),
            //   child: 
            //   Text(
            //     "   “Dear dog parents, take a\nmoment to go through these”",

                
            //      style: AppStyles.subTitleStyle
            //   ),

            // ),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 50.0, right: 30),
              child: Container(
                height: 60,
                width: 365,
                decoration:const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
Color.fromARGB(255, 218, 135, 104),
                                                                                                                                        Color.fromARGB(255, 218, 135, 104),
                    

                ],
              ),
            ),
                // color: Color.fromARGB(
                //   255,
                //   28,
                //   163,
                //   41,
                // ),
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) => const ScreenFoodsToAvoid()),
                    );
                  },
                  child: Text(
                    "Foods to Avoid",
                    style: GoogleFonts.robotoCondensed(
                        //color: const Color.fromARGB(255, 205, 189, 175),
                                                color: Colors.white,

                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            //-------------vaccination ages
            Padding(
              padding: const EdgeInsets.only(left: 50.0, right: 30),
              child: Container(
                height: 60,
                width: 365,
                 decoration:const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [  
                  Color.fromARGB(255, 218, 135, 104),
                                                                                                                                        Color.fromARGB(255, 218, 135, 104),

                ],
              ),
            ),
                // color: Color.fromARGB(
                //   255,
                //   28,
                //   163,
                //   41,
                // ),
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) => const ScreenVaccinationAges()),
                    );
                  },
                  child: Text(
                    "Vaccination ages",
                    style: GoogleFonts.robotoCondensed(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            //---------------vacccinations for dogs
            Padding(
              padding: const EdgeInsets.only(left: 50.0, right: 30),
              child: Container(
                height: 60,
                width: 365,
                // color: Color.fromARGB(
                //   255,
                //   28,
                //   163,
                //   41,
                // ),
                decoration:const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                    Color.fromARGB(255, 218, 135, 104),
                                                                                                                                        Color.fromARGB(255, 218, 135, 104),

                ],
              ),
            ),
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) => const ScreenVccines()),
                    );
                  },
                  child: Text(
                    "Vaccinations for dogs",
                    style: GoogleFonts.robotoCondensed(
                        //color: const Color.fromARGB(255, 205, 189, 175),
                                                color: Colors.white,

                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            //List of vet hospitals
            Padding(
              padding: const EdgeInsets.only(left: 50.0, right: 30),
              child: Container(
                height: 60,
                width: 365,
                // color: Color.fromARGB(
                //   255,
                //   28,
                //   163,
                //   41,
                // ),
                decoration:const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [

                    // Color.fromARGB(180, 0, 0, 0),
                    // Color.fromARGB(180, 0, 0, 0),
                    //                                                          const Color.fromARGB(255, 160, 223, 138),
                                                                    Color.fromARGB(255, 218, 135, 104),
                                                                                                                                        Color.fromARGB(255, 218, 135, 104),


                ],
              ),
            ),
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) =>  SleepPosition()),
                    );
                  },
                  child: Text(
                    "Dog Sleeping Positions",
                    style: GoogleFonts.robotoCondensed(
                        color:  Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                ),
              ),
            ),
            ClipRRect(
        borderRadius: BorderRadius.circular(25), // Circular shape
        child: Image.asset(
          'assets/Images/smile.png', // Make sure to add this path in your pubspec.yaml
          width: 70,
          height: 150,
          fit: BoxFit.cover,
        ),
      ),
            SizedBox(height: 15,),
          ]),
        ),
      );
    
  }
  
}
