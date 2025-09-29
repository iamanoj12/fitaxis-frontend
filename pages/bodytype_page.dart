import 'package:flutter/material.dart';
import '../styles.dart';
import 'fitnessgoal_page.dart';

class BodyTypePage extends StatelessWidget {
  final int age;
  final double height;
  final double weight;

  BodyTypePage({
    required this.age,
    required this.height,
    required this.weight,
  });

  final options = ["Ectomorph", "Mesomorph", "Endomorph"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: progressIndicator(
              5,
              8,
            ), // pass current step + total steps
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Text(
              "Select your body type",
              style: headingStyle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Options
            ...options.map((e) => _optionCard(context, e)).toList(),

            const Spacer(),

            // Image at bottom
            SizedBox(
              height: 300,
              child: Image.asset(
                "assets/body_types.png",
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _optionCard(BuildContext ctx, String text) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
      child: ListTile(
        title: Text(
          text,
          style: optionStyle,
          textAlign: TextAlign.center,
        ),
        onTap: () {
          Navigator.push(
            ctx,
            MaterialPageRoute(builder: (_) => FitnessGoalPage()),
          );
        },
      ),
    );
  }
}
