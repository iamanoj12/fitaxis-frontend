import 'package:flutter/material.dart';
import '../styles.dart';

class SupplementDetailPage extends StatelessWidget {
  final String title;
  final String description;
  final String note;
  final bool isSteroid;

  const SupplementDetailPage({
    Key? key,
    required this.title,
    required this.description,
    required this.note,
    this.isSteroid = false,
  }) : super(key: key);

  // Map every item to its own image
  static const Map<String, String> imagePaths = {
    // Supplements
    "Mass Gainer": "assets/mass_gainer.png",
    "Creatine": "assets/images/creatine.png",
    "BCAA": "assets/images/bcaa.png",
    "Fish Oil": "assets/images/fish_oil.png",
    "Protein Powder": "assets/images/protein_powder.png",
    "Peanut Butter": "assets/images/peanut_butter.png",
    "Oats": "assets/images/oats.png",

    // Steroids
    "Testosterone": "assets/images/testosterone.png",
    "Anadrol": "assets/images/anadrol.png",
    "Dianabol": "assets/images/dianabol.png",
    "Trenbolone": "assets/images/trenbolone.png",

    // Myths (optional images if you want)
    "Lifting makes you bulky instantly":
        "assets/images/myth_bulky.png",
    "You can spot-reduce fat": "assets/images/myth_spot_reduce.png",
    "Supplements replace proper diet":
        "assets/images/myth_supplements.png",
    "Cardio kills muscle gains": "assets/images/myth_cardio.png",
  };

  @override
  Widget build(BuildContext context) {
    final color = isSteroid ? Colors.red : Colors.green;

    // pick the image for current title
    final imagePath =
        imagePaths[title] ?? "assets/images/placeholder.png";

    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: headingStyle.copyWith(color: color.shade800),
        ),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: color.shade800),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //  Dedicated image for this field
            Center(
              child: Image.asset(
                imagePath,
                height: 180,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.image_not_supported,
                    size: 100,
                    color: Colors.grey,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // Description
            Text(
              description,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade800,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Note section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSteroid
                    ? Colors.red.shade50
                    : Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                note,
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.normal,
                  color: isSteroid
                      ? Colors.red.shade700
                      : Colors.green.shade700,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
