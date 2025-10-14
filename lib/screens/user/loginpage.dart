import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pawfect_app_dogcare/screens/dogdetail/name.dart';
import 'package:pawfect_app_dogcare/screens/home/home.dart';
import 'package:pawfect_app_dogcare/screens/user/registration_screen.dart';
import 'package:pawfect_app_dogcare/utils/colors.dart';
import 'package:pawfect_app_dogcare/utils/customtextfield.dart';
import 'package:pawfect_app_dogcare/utils/styles.dart';
import 'package:pawfect_app_dogcare/widgets/bottom_nav/bottom_navigation.dart';

import '../../utils/error_handler.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
    final TextEditingController _resetEmailController = TextEditingController();


  bool _isLoading = false;
    bool _isPasswordVisible = false; 


  Future<void> _login() async {
    setState(() {
      _isLoading = true;
    });

    try {
      await _auth.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      _showSuccessDialog();
    } on FirebaseAuthException catch (e) {
      _showErrorDialog(e);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

Future<void> _resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      _showResetSuccessDialog();
    } on FirebaseAuthException catch (e) {
      _showErrorDialog(e);
    }
  }

  void _showForgotPasswordDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Reset Password"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Enter your email address to reset your password"),
            SizedBox(height: 16),
            CustomTextField(
              controller: _resetEmailController,
              keyboardType: TextInputType.emailAddress,
              label: "Email",
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _resetPassword(_resetEmailController.text);
              _resetEmailController.clear();
            },
            child: Text("Reset Password"),
          ),
        ],
      ),
    );
  }

  void _showResetSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Password Reset Email Sent"),
        content: Text("Please check your email to reset your password."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }





  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text("Login Successful"),
        content: Text("Welcome back! You have successfully logged in."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) =>  DogNameScreen()),
              );
            },
            child: Text("Continue"),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(FirebaseAuthException e) {
  //  final errorMessage = ErrorHandler.getFirebaseAuthErrorMessage(e.code);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Login Failed"),
        content: Text("Invalid Credentials"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
        _resetEmailController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildGradientBackground(),
          _buildLoginContent(),
        ],
      ),
    );
  }

  Widget _buildGradientBackground() {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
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
        padding: const EdgeInsets.only(top: 60, left: 22),
        child: Column(
          children: [
            Text("Start Your Journey With Us", style: TextStyle(color: Colors.white,fontSize: 24,
                fontWeight: FontWeight.w700,
                fontStyle: FontStyle.italic,
                shadows: [
                  Shadow(
            offset: Offset(2.0, 2.0),
            blurRadius: 9.0,
            color: Colors.black.withOpacity(0.5),
                  ),
                ],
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
          ],
        ),
      ),
    );
  }

  Widget _buildLoginContent() {
    return Padding(
      padding: const EdgeInsets.only(top: 200),
      child: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: AppColors.containerBackground,
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Welcome Back!", style: AppStyles.subTitleStyle),
                SizedBox(height: 40),
                CustomTextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  label: "Email",
                ),
                SizedBox(height: 16),
                CustomTextField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible, 
                  label: "Password",
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      color: AppColors.buttonColor,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible; 
                      });
                    },
                  ),
                ),
                SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _showForgotPasswordDialog,
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: AppColors.buttonColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 25),
                _isLoading
                    ? CircularProgressIndicator()
                    : SizedBox(
                        width: 150,
                        child: ElevatedButton(
                          onPressed: _login,
                         style: AppStyles.elevatedButtonStyle,
                          
                          child: Text(
                            "Login",
                            style: TextStyle(color: AppColors.textWhite,),
                          ),
                        ),
                      ),
                SizedBox(height: 16),
                Text("OR"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RegistrationScreen(),
                      ),
                    );
                  },
                  child: Text("Create an account"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}  

