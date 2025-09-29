import 'package:flutter/material.dart';

const Color neonGreen = Color(0xFFCCFF00);
const Color blueAccent = Color(0xFF007BFF);

TextStyle headingStyle = TextStyle(
  fontSize: 22,
  fontWeight: FontWeight.bold,
  color: Colors.black,
);

TextStyle optionStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: Colors.black,
);

/// Progress indicator widget for onboarding
Widget progressIndicator(int step, int totalSteps) {
  return SizedBox(
    width: 28, // smaller size for AppBar
    height: 28,
    child: CircularProgressIndicator(
      value: step / totalSteps, //  progress (0.0 to 1.0)
      strokeWidth: 3, // thinner line
      backgroundColor: Colors.grey.shade300,
      valueColor: AlwaysStoppedAnimation<Color>(
        Colors.blue,
      ), // progress color
    ),
  );
}
