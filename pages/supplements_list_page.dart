import 'package:flutter/material.dart';
import '../styles.dart';
import 'supplement_detail_page.dart';

class SupplementsListPage extends StatefulWidget {
  final bool isSteroid;
  final bool isMyth;

  SupplementsListPage({this.isSteroid = false, this.isMyth = false});

  @override
  State<SupplementsListPage> createState() =>
      _SupplementsListPageState();
}

class _SupplementsListPageState extends State<SupplementsListPage> {
  final supplements = [
    "Mass Gainer",
    "Creatine",
    "BCAA",
    "Fish Oil",
    "Protein Powder",
    "Peanut Butter",
    "Oats",
  ];

  final steroids = [
    "Testosterone",
    "Anadrol",
    "Dianabol",
    "Trenbolone",
  ];

  final myths = [
    "Lifting makes you bulky instantly",
    "You can spot-reduce fat",
    "Supplements replace proper diet",
    "Cardio kills muscle gains",
  ];

  final details = {
    // Supplements
    "Mass Gainer":
        "Helps in weight and muscle gain with high calories.",
    "Creatine": "Boosts strength and improves performance.",
    "BCAA": "Supports muscle recovery and reduces fatigue.",
    "Fish Oil": "Good for heart health and joints.",
    "Protein Powder": "Essential for muscle growth and repair.",
    "Peanut Butter": "Rich in protein and healthy fats.",
    "Oats": "Great source of fiber and slow-digesting carbs.",

    // Steroids
    "Testosterone":
        "An anabolic steroid that promotes muscle growth.",
    "Anadrol":
        "Increases red blood cell count and boosts size rapidly.",
    "Dianabol": "Popular for bulking cycles, fast strength gains.",
    "Trenbolone": "Extremely powerful, used for rapid muscle growth.",

    // Myths
    "Lifting makes you bulky instantly":
        "❌ Myth: Muscle growth takes months/years of consistent training, not overnight.",
    "You can spot-reduce fat":
        "❌ Myth: Fat loss happens overall, not just in targeted areas.",
    "Supplements replace proper diet":
        "❌ Myth: Supplements only assist. Real food is always the foundation.",
    "Cardio kills muscle gains":
        "❌ Myth: Moderate cardio supports fat loss and heart health without killing gains.",
  };

  // For expanded state of myths
  final Map<String, bool> expanded = {};

  Widget _itemCard(BuildContext context, String text) {
    final color = widget.isMyth
        ? Colors.blue
        : (widget.isSteroid ? Colors.red : Colors.green);

    final icon = widget.isMyth
        ? Icons.question_answer_rounded
        : (widget.isSteroid
              ? Icons.warning_amber_rounded
              : Icons.local_hospital);

    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ),
            leading: Icon(icon, color: color.shade700, size: 32),
            title: Text(
              text,
              style: optionStyle.copyWith(
                fontWeight: FontWeight.bold,
                color: color.shade800,
              ),
            ),
            trailing: widget.isMyth
                ? Icon(
                    expanded[text] == true
                        ? Icons.expand_less
                        : Icons.expand_more,
                    color: color.shade600,
                  )
                : Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                    color: color.shade300,
                  ),
            onTap: () {
              if (widget.isMyth) {
                // Toggle expand/collapse for myths
                setState(() {
                  expanded[text] = !(expanded[text] ?? false);
                });
              } else {
                //  Navigate to detail page with correct image & description
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SupplementDetailPage(
                      title: text,
                      description:
                          details[text] ?? "Details about $text",
                      note: widget.isSteroid
                          ? "Note:⚠️ This is a steroid. Consult a doctor before use."
                          : "Note:ℹ️ Use this supplement responsibly along with a balanced diet.",
                      isSteroid: widget.isSteroid,
                    ),
                  ),
                );
              }
            },
          ),
          if (widget.isMyth && expanded[text] == true)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              child: Text(
                details[text] ?? "Explanation not available",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.isMyth
        ? myths
        : (widget.isSteroid ? steroids : supplements);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isMyth
              ? "Myth or Fact"
              : (widget.isSteroid ? "Steroids" : "Supplements"),
          style: headingStyle.copyWith(
            color: widget.isMyth
                ? Colors.blue.shade800
                : (widget.isSteroid
                      ? Colors.red.shade800
                      : Colors.black),
          ),
        ),
      ),
      body: ListView(
        children: items.map((e) => _itemCard(context, e)).toList(),
      ),
    );
  }
}
