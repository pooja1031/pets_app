import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pawfect_app_dogcare/sevices/auth_services.dart';
import 'package:pawfect_app_dogcare/utils/colors.dart';
import 'package:pawfect_app_dogcare/utils/styles.dart';


class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(); 
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameController = TextEditingController();
  final _authService = AuthService();
    File? _profileImage;

  bool _isLoading = false;

  bool _isPasswordVisible = false; 
  bool _isConfirmPasswordVisible = false; 
 Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }
  Future<String?> _uploadProfileImage(String userId) async {
    if (_profileImage == null) return null;

    try {
      final storage = FirebaseStorage.instance;
      final ref = storage.ref().child('profile_images/$userId.jpg');
      await ref.putFile(_profileImage!);
      return await ref.getDownloadURL();
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }
  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      if (_passwordController.text != _confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Passwords do not match")),
        );
        return;
      }
      setState(() => _isLoading = true);
      try {
        final user = await _authService.registerWithEmailPassword(
          _emailController.text,
          _passwordController.text,
          _nameController.text,
        );
        if (user != null) {
           final profileImageUrl = await _uploadProfileImage(user.uid);
          
          // Update user profile with image URL
          await _authService.updateUserProfile(
            user.uid, 
            profileImageUrl: profileImageUrl
          );
          await _showSuccessDialog();
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Registration failed: ${e.toString()}')),
        );
      }
      setState(() => _isLoading = false);
    }
  }

Widget _buildProfileImagePicker() {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (context) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: Icon(Icons.camera_alt),
                    title: Text('Take a Photo'),
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage(ImageSource.camera);
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.photo_library),
                    title: Text('Choose from Gallery'),
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage(ImageSource.gallery);
                    },
                  ),
                ],
              ),
            );
          },
          child: CircleAvatar(
            radius: 60,
            backgroundColor: Colors.grey[300],
            backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
            child: _profileImage == null 
              ? Icon(Icons.camera_alt, size: 50, color: Colors.grey[600]) 
              : null,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Add Profile Picture',
          style: TextStyle(color: Colors.grey[600]),
        ),
      ],
    );
  }

  Future<void> _showSuccessDialog() async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Registration Successful"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle_outline,
              color: Colors.green,
              size: 50,
            ),
            const SizedBox(height: 16),
            Text("Welcome ${_nameController.text}!\nYour account has been created successfully."),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text(
              "Continue to Login",
              style: TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildBackground(),
          _buildFormContainer(),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            // AppColors.primaryGradientStart,
            // AppColors.primaryGradientEnd,

            Color.fromARGB(255, 232, 213, 197),

 Color(0xFFE6E1DD),
                Color.fromARGB(255, 200, 234, 203),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 30, left: 40),
        child: Column(
          children: [
            Text(
              "Register",
              style: AppStyles.titleStyle,
            ),
            SizedBox(height: 15,),
               ClipRRect(
        borderRadius: BorderRadius.circular(25), // Circular shape
        child: Image.asset(
          'assets/Images/smile.png', // Make sure to add this path in your pubspec.yaml
          width: 70,
          height: 150,
          fit: BoxFit.cover,
        ),
      ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormContainer() {
    return Padding(
      padding: const EdgeInsets.only(top: 200),
      child: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: AppColors.containerBackground,
        ),
        height: double.infinity,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("Create Account", style: AppStyles.subTitleStyle),
                  const SizedBox(height: 40),
                   _buildProfileImagePicker(), // Add profile image picker
                  const SizedBox(height: 20),
                  _buildTextFormField(_nameController, "Full Name", "Please enter your name"),
                  const SizedBox(height: 16),
                  _buildTextFormField(_emailController, "Email", "Please enter a valid email",
                      isEmail: true),
                  const SizedBox(height: 16),
                  _buildPasswordFormField(
                    _passwordController,
                    "Password",
                    "Please enter password",
                    isPassword: true,
                    isVisible: _isPasswordVisible,
                    onVisibilityChanged: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildPasswordFormField(
                    _confirmPasswordController,
                    "Confirm Password",
                    "Please confirm password",
                    isConfirmPassword: true,
                    isVisible: _isConfirmPasswordVisible,
                    onVisibilityChanged: () {
                      setState(() {
                        _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                      });
                    },
                  ),
                  const SizedBox(height: 25),
                  _isLoading ? const CircularProgressIndicator() : _buildRegisterButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField(TextEditingController controller, String label, String errorText,
      {bool isEmail = false}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value?.isEmpty ?? true) return errorText;
        if (isEmail &&
            !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value!)) {
          return 'Please enter a valid email';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordFormField(
    TextEditingController controller,
    String label,
    String errorText, {
    bool isPassword = false,
    bool isConfirmPassword = false,
    bool isVisible = false,
    VoidCallback? onVisibilityChanged,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          icon: Icon(
            isVisible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey,
          ),
          onPressed: onVisibilityChanged,
        ),
      ),
      obscureText: !isVisible,
      validator: (value) {
        if (value?.isEmpty ?? true) return errorText;
        if (isPassword && value!.length < 6) {
          return 'Password must be at least 6 characters';
        }
        if (isConfirmPassword && value != _passwordController.text) {
          return 'Passwords do not match';
        }
        return null;
      },
    );
  }

  Widget _buildRegisterButton() {
    return SizedBox(
      width: 150,
      child: ElevatedButton(
        onPressed: _register,
        style: AppStyles.elevatedButtonStyle,
        child: const Text(
          "Register",
          style: TextStyle(color: AppColors.textWhite),
        ),
      ),
    );
  }
}