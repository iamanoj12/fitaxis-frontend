import 'package:flutter/material.dart';
import '../styles.dart';

class ChangeGoalPage extends StatefulWidget {
  @override
  _ChangeGoalPageState createState() => _ChangeGoalPageState();
}

class _ChangeGoalPageState extends State<ChangeGoalPage> {
  final goals = [
    "Maintain Weight",
    "Cutting",
    "Bulking",
    "Weight Loss",
  ];
  String? selectedGoal;

  void _saveGoal() {
    if (selectedGoal == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please select a goal"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // TODO: Save selected goal in SharedPreferences or DB
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Goal updated to $selectedGoal "),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Change Goal")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Select your new goal", style: headingStyle),
            SizedBox(height: 20),
            ...goals.map((goal) {
              return Card(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(goal, style: optionStyle),
                  trailing: selectedGoal == goal
                      ? Icon(
                          Icons.check_circle,
                          color: const Color.fromARGB(
                            255,
                            105,
                            125,
                            27,
                          ),
                        )
                      : null,
                  onTap: () {
                    setState(() {
                      selectedGoal = goal;
                    });
                  },
                ),
              );
            }).toList(),
            Spacer(),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: neonGreen,
                  shape: StadiumBorder(),
                  padding: EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                ),
                onPressed: _saveGoal,
                child: Text(
                  "Save",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
