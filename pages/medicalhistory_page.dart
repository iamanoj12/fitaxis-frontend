import 'package:flutter/material.dart';
import '../styles.dart';
import 'signup_page.dart';

class MedicalHistoryPage extends StatelessWidget {
  final options = [
    "Diabetes",
    "Asthma",
    "Blood Pressure",
    "Thyroid",
    "Fatty Liver Problem",
    "None",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: progressIndicator(
              7,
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
              "Any medical history?",
              style: headingStyle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Options
            ...options.map((e) => _optionCard(context, e)).toList(),

            const Spacer(),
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
            MaterialPageRoute(builder: (_) => SignUpPage()),
          );
        },
      ),
    );
  }
}
