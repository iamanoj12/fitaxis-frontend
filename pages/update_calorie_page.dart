import 'package:flutter/material.dart';
import '../styles.dart';

class UpdateCaloriePage extends StatefulWidget {
  @override
  _UpdateCaloriePageState createState() => _UpdateCaloriePageState();
}

class _UpdateCaloriePageState extends State<UpdateCaloriePage> {
  final controller = TextEditingController();
  final focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  void _saveCalorie() {
    if (controller.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please enter your calorie intake"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final calories = int.tryParse(controller.text);
    if (calories == null || calories < 1000 || calories > 15000) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Calories must be between 1000 and 15000"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // TODO: Save calorie update in DB or SharedPreferences
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Calorie intake updated successfully "),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Calorie Intake")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Enter updated calorie intake", style: headingStyle),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  width: 140,
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "0",
                      hintStyle: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 40,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  "kcal",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              "Note: Type calorie of one day",
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: neonGreen,
                shape: StadiumBorder(),
                padding: EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              onPressed: _saveCalorie,
              child: Text(
                "Save",
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
