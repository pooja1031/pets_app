import 'package:flutter/material.dart';

class SleepPosition extends StatefulWidget {
  const SleepPosition({super.key});

  @override
  State<SleepPosition> createState() => _SleepPositionState();
}

class _SleepPositionState extends State<SleepPosition> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(left: 3.0),
          child: Text(
            "Dog Sleeping Position",
            style: TextStyle(
              fontSize: 24,
              color: Colors.black,
              fontWeight: FontWeight.bold
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 232, 213, 197),
              Color.fromARGB(255, 200, 234, 203),
              Color(0xFFE6E1DD),
              Color.fromARGB(255, 200, 234, 203),
            ],
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/Images/sleeping-Photoroom.png',
              fit: BoxFit.contain,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
            ),
            // Bottom right corner image
            Positioned(
              bottom: 16, // Adjust as needed
              right: 16, // Adjust as needed
              child: Image.asset(
          'assets/Images/smile.png', // Make sure to add this path in your pubspec.yaml
                width: 100, // Adjust width as needed
                height: 100, // Adjust height as needed
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}