import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../styles.dart';
import 'exercises_page.dart';
import 'diet_page.dart';
import 'diet_result_page.dart';
import 'followup_page.dart';
import 'supplements_page.dart';
import 'profile_page.dart';
import 'bmi_calculator_page.dart';
import 'chatbot_page.dart'; //  make sure this file exists

class MainPage extends StatelessWidget {
  final sections = [
    {"title": "Exercises", "icon": Icons.fitness_center},
    {"title": "Diet", "icon": Icons.restaurant_menu},
    {"title": "Follow Up", "icon": Icons.track_changes},
    {"title": "BMI Calculator", "icon": Icons.monitor_weight},
    {"title": "Supplements", "icon": Icons.local_hospital},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Main Page", style: headingStyle),
        actions: [
          IconButton(
            icon: Icon(
              Icons.account_circle,
              size: 30,
              color: const Color.fromARGB(255, 33, 82, 102),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfilePage()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          itemCount: sections.length,
          separatorBuilder: (_, __) => SizedBox(height: 16),
          itemBuilder: (context, index) {
            final item = sections[index];
            return Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                leading: Icon(
                  item["icon"] as IconData,
                  size: 36,
                  color: const Color.fromARGB(255, 105, 125, 27),
                ),
                title: Text(
                  item["title"] as String,
                  style: headingStyle.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: const Color.fromARGB(255, 121, 29, 29),
                ),
                onTap: () {
                  if (item["title"] == "Exercises") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ExercisesPage(),
                      ),
                    );
                  } else if (item["title"] == "Diet") {
                    _openDietSection(context);
                  } else if (item["title"] == "Follow Up") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FollowUpPage(),
                      ),
                    );
                  } else if (item["title"] == "BMI Calculator") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BMICalculatorPage(),
                      ),
                    );
                  } else if (item["title"] == "Supplements") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SupplementsPage(),
                      ),
                    );
                  }
                },
              ),
            );
          },
        ),
      ),

      // Floating Chatbot Button with Image
      floatingActionButton: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ChatbotPage()),
          );
        },
        child: Container(
          height: 75, // Bigger size
          width: 75,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                Color(0xFF6DD5FA),
                Color(0xFF2980B9),
              ], // gradient
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/IMG_1713.png', //  put your logo here
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  /// Helper function to handle Diet navigation smartly
  Future<void> _openDietSection(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final savedPlan = prefs.getString("diet_plan");

    if (savedPlan != null && savedPlan.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Loaded your saved diet plan "),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DietResultPage(plan: savedPlan),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DietPage()),
      );
    }
  }
}
