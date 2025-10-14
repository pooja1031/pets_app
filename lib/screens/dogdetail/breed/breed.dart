// dog_breed_screen.dart

import 'package:flutter/material.dart';
import 'package:pawfect_app_dogcare/screens/dogdetail/gender.dart';
import 'package:pawfect_app_dogcare/screens/dogdetail/name.dart';
import 'package:pawfect_app_dogcare/utils/colors.dart';
import 'package:pawfect_app_dogcare/utils/styles.dart';

class DogBreedScreen extends StatefulWidget {
  final String dogName;
  final DateTime dateOfBirth;
  final double age;

  const DogBreedScreen({
    required this.dogName,
    required this.dateOfBirth,
    required this.age,
  });

  @override
  _DogBreedScreenState createState() => _DogBreedScreenState();
}

class _DogBreedScreenState extends State<DogBreedScreen> {
  String? selectedBreed;
  List<String> breeds = [];
  bool isLoading = false; // No longer need loading state for static data
  TextEditingController searchController = TextEditingController();
  List<String> filteredBreeds = [];

  @override
  void initState() {
    super.initState();
    fetchBreeds();
  }

  // Using static list of dog breeds instead of API
  Future<void> fetchBreeds() async {
    // List of dog breeds
    List<String> breedsList = [
      "Labrador Retriever",
      "German Shepherd",
      "Golden Retriever",
      "Bulldog",
      "Poodle",
      "Beagle",
      "Rottweiler",
      "Yorkshire Terrier",
      "Dachshund",
      "Boxer",
      "Shih Tzu",
      "Chihuahua",
      "Siberian Husky",
      "Doberman Pinscher",
      "Great Dane",
      "Pomeranian",
      "Border Collie",
      "Cocker Spaniel",
      "Australian Shepherd",
      "Bichon Frise",
    ];

    // Simulate network delay
    await Future.delayed(Duration(seconds: 1));

    setState(() {
      breeds = breedsList;
      filteredBreeds = breedsList;
      isLoading = false;
    });
  }

  void filterBreeds(String query) {
    setState(() {
      filteredBreeds = breeds
          .where((breed) => breed.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }
    //final Color customColor = Color.fromRGBO(28, 163, 41, 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color.fromRGBO(164, 200, 168, 1) ,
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
                    "What breed is ${widget.dogName}?",
                    style: AppStyles.titleStyle,
                  ),
                  SizedBox(height: 20),
                  // Search TextField
                  TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: 'Search breeds...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onChanged: filterBreeds,
                  ),
                  SizedBox(height: 20),
                  if (isLoading)
                    Center(child: CircularProgressIndicator())
                  else if (filteredBreeds.isEmpty)
                    Center(
                      child: Text(
                        'No breeds found',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  else
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListView.builder(
                          itemCount: filteredBreeds.length,
                          itemBuilder: (context, index) {
                            final breed = filteredBreeds[index];
                            return ListTile(
                              title: Text(breed),
                              selected: selectedBreed == breed,
                              selectedTileColor: AppColors.buttonColor.withOpacity(0.1),
                              onTap: () {
                                setState(() {
                                  selectedBreed = breed;
                                });
                              },
                              trailing: selectedBreed == breed
                                  ? Icon(Icons.check_circle, color: AppColors.buttonColor)
                                  : null,
                            );
                          },
                        ),
                      ),
                    ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 28, 163, 41), // Set background color to green
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Set circular border radius
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40), // Adjust the height and width
                  ),                       onPressed: selectedBreed == null
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DogGenderScreen(
                                    dogName: widget.dogName,
                                    dateOfBirth: widget.dateOfBirth,
                                    age: widget.age,
                                    breed: selectedBreed!,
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

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}