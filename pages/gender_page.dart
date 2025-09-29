import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../styles.dart';
import 'age_page.dart';
import 'main_page.dart'; // redirect after login

class GenderPage extends StatelessWidget {
  void _showLoginSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Text(
                  "Log in to your account",
                  style: headingStyle.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 20),

              //  Google Login Button
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: StadiumBorder(),
                  side: BorderSide(color: Colors.grey.shade300),
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),
                icon: Icon(
                  Icons.g_mobiledata,
                  size: 28,
                  color: Colors.red,
                ),
                label: Text(
                  "Continue with Google",
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
                onPressed: () async {
                  final GoogleSignIn _googleSignIn = GoogleSignIn();
                  try {
                    final account = await _googleSignIn.signIn();
                    if (account != null) {
                      // Save login state
                      final prefs =
                          await SharedPreferences.getInstance();
                      await prefs.setBool("isLoggedIn", true);

                      Navigator.pop(context); // close bottom sheet
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => MainPage()),
                      );
                    }
                  } catch (error) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Login failed: $error")),
                    );
                  }
                },
              ),
              SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: progressIndicator(
              1,
              8,
            ), // pass current step + total steps
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 30),
          Text("What's your gender?", style: headingStyle),
          SizedBox(height: 20),
          _optionCard(context, "Male"),
          _optionCard(context, "Female"),
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.only(bottom: 30.0),
            child: Column(
              children: [
                Text(
                  "Already have an account?",
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
                SizedBox(height: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: StadiumBorder(),
                    padding: EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 10,
                    ),
                  ),
                  onPressed: () => _showLoginSheet(context),
                  child: Text(
                    "Log In",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _optionCard(BuildContext ctx, String text) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: ListTile(
        title: Text(text, style: optionStyle),
        onTap: () {
          Navigator.push(
            ctx,
            MaterialPageRoute(builder: (_) => AgePage()),
          );
        },
      ),
    );
  }
}
