import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ScreenFoodsToAvoid extends StatefulWidget {
  const ScreenFoodsToAvoid({super.key});

  @override
  State<ScreenFoodsToAvoid> createState() => _ScreenFoodsToAvoidState();
}

class _ScreenFoodsToAvoidState extends State<ScreenFoodsToAvoid> {
  @override
  Widget build(BuildContext context) {
    // Get the screen size
    final Size screenSize = MediaQuery.of(context).size;

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 205, 189, 175),
        appBar: AppBar(
          toolbarHeight: 110,
            backgroundColor: Colors.transparent,
        elevation: 0,
          title: Text(
            "Doggie Food No No's",
            style: TextStyle(
              fontWeight: FontWeight.bold, 
              fontSize: 28
            ),
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromARGB(255, 223, 203, 186),
                Color.fromARGB(255, 124, 232, 128),
                Colors.green,
              ],
            ),
          ),
          child: Column(
            children: [
              // Responsive image using LayoutBuilder
              LayoutBuilder(
                builder: (context, constraints) {
                  return Center(
                    child: Image.asset(
                      "assets/Images/dogggyyfood.png",
                      width: constraints.maxWidth * 0.99, // 90% of container width
                      height: screenSize.height * 0.6, // 40% of screen height
                      fit: BoxFit.contain, // Maintains aspect ratio
                    ),
                  );
                },
              ),
              
              // Lottie animation
              Padding(
                padding: const EdgeInsets.only(left: 90.0, right: 20),
                child: Lottie.asset(
                  "animations/animation_ln7nb221.json",
                  width: screenSize.width * 0.6, // 60% of screen width
                  height: screenSize.height * 0.2, // 20% of screen height
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}