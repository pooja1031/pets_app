class DogDetails {
  final String name;
  final DateTime dateOfBirth;
  final String breed;
  final String gender;
  final double age;

  DogDetails({
    required this.name,
    required this.dateOfBirth,
    required this.breed,
    required this.gender,
    required this.age,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'dateOfBirth': dateOfBirth,
      'breed': breed,
      'gender': gender,
      'age': age,
    };
  }
}
