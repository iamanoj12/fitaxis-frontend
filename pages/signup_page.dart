import 'package:flutter/material.dart';
import '../styles.dart';
import 'motivation_page.dart';

class SignUpPage extends StatelessWidget {
  void _googleSignUp(BuildContext context) {
    // TODO: Implement Google Sign-In using FirebaseAuth or another SDK
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Google Sign-Up (Placeholder)"),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    // After success, go to Motivation Page
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => MotivationPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(""),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green.shade100, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Title
                Text(
                  "Sign Up with Google",
                  style: headingStyle.copyWith(fontSize: 24),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),

                // Tagline
                Text(
                  "Your journey to a healthier you starts here 💪",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // Google Sign-Up Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.login, color: Colors.black),
                    label: Text(
                      "Continue with Google",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: neonGreen,
                      elevation: 4,
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () => _googleSignUp(context),
                  ),
                ),

                const SizedBox(height: 50),

                // Footer privacy note
                Text(
                  "We respect your privacy. No spam, ever!",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
