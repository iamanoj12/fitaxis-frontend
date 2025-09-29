import 'package:flutter/material.dart';
import '../styles.dart';
import 'supplements_list_page.dart';

class SupplementsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Supplements", style: headingStyle)),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          _categoryCard(context, "Supplements", false, false),
          _categoryCard(context, "Steroids", true, false),
          _categoryCard(
            context,
            "Myth or Fact",
            false,
            true,
          ), // New section
        ],
      ),
    );
  }

  Widget _categoryCard(
    BuildContext context,
    String title,
    bool isSteroid,
    bool isMyth,
  ) {
    return Card(
      elevation: 6,
      margin: EdgeInsets.symmetric(vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        leading: Icon(
          isMyth
              ? Icons.question_answer_rounded
              : (isSteroid
                    ? Icons.warning_amber_rounded
                    : Icons.local_hospital),
          color: isMyth
              ? Colors.blue.shade700
              : (isSteroid
                    ? Colors.red.shade700
                    : Colors.green.shade700),
          size: 36,
        ),
        title: Text(
          title,
          style: headingStyle.copyWith(
            color: isMyth
                ? Colors.blue.shade800
                : (isSteroid ? Colors.red.shade800 : Colors.black),
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SupplementsListPage(
                isSteroid: isSteroid,
                isMyth: isMyth, //  pass myth flag too
              ),
            ),
          );
        },
      ),
    );
  }
}
