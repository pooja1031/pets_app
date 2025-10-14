
// dog_birthday_screen.dart
import 'package:flutter/material.dart';
import 'package:pawfect_app_dogcare/screens/dogdetail/breed/breed.dart';
import 'package:pawfect_app_dogcare/screens/dogdetail/name.dart';
import 'package:pawfect_app_dogcare/utils/colors.dart';
import 'package:pawfect_app_dogcare/utils/styles.dart';

class DogBirthdayScreen extends StatefulWidget {
  final String dogName;

  const DogBirthdayScreen({required this.dogName});

  @override
  _DogBirthdayScreenState createState() => _DogBirthdayScreenState();
}

class _DogBirthdayScreenState extends State<DogBirthdayScreen> {
  DateTime? selectedDate;

  double calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    final difference = now.difference(birthDate);
    return difference.inDays / 365.25; // Returns age in years with decimals
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Stack(
        children: [
          Container(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "When was ${widget.dogName} born?",
                    style: AppStyles.titleStyle,
                  ),
                  SizedBox(height: 40),
                  Card(
                    child: CalendarDatePicker(
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                      onDateChanged: (DateTime date) {
                        setState(() {
                          selectedDate = date;
                        });
                      },
                    ),
                  ),
                  if (selectedDate != null) ...[
                    SizedBox(height: 20),
                    Text(
                      "${widget.dogName}'s age: ${calculateAge(selectedDate!).toStringAsFixed(1)} years",
                      style: AppStyles.subTitleStyle,
                    ),
                  ],
                  Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
 style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 28, 163, 41), // Set background color to green
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Set circular border radius
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40), // Adjust the height and width
                  ),                      onPressed: selectedDate == null
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DogBreedScreen(
                                    dogName: widget.dogName,
                                    dateOfBirth: selectedDate!,
                                    age: calculateAge(selectedDate!),
                                  ),
                                ),
                              );
                            },
                      child: Text('Next'),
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
}
