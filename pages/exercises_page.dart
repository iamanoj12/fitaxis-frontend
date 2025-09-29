import 'package:flutter/material.dart';
import '../styles.dart';

class ExercisesPage extends StatelessWidget {
  final upperBody = [
    "Biceps",
    "Triceps",
    "Shoulders",
    "Chest",
    "Back",
  ];
  final lowerBody = ["Legs"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Exercises", style: headingStyle)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _mainOptionCard(
              context,
              "Upper Body",
              Icons.fitness_center,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExerciseCategoryPage(
                      title: "Upper Body",
                      items: upperBody,
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 20),
            _mainOptionCard(
              context,
              "Lower Body",
              Icons.accessibility_new,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExerciseCategoryPage(
                      title: "Lower Body",
                      items: lowerBody,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _mainOptionCard(
    BuildContext context,
    String text,
    IconData icon,
    VoidCallback onTap,
  ) {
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
          icon,
          size: 40,
          color: const Color.fromARGB(255, 105, 125, 27),
        ),
        title: Text(
          text,
          style: headingStyle.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 18,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}

//  Sub-page to show exercise categories after choosing upper/lower body
class ExerciseCategoryPage extends StatelessWidget {
  final String title;
  final List<String> items;

  ExerciseCategoryPage({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title, style: headingStyle)),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            margin: EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 14,
              ),
              title: Text(
                items[index],
                style: optionStyle.copyWith(fontSize: 18),
              ),
              trailing: Icon(
                Icons.fitness_center,
                size: 24,
                color: const Color.fromARGB(255, 105, 125, 27),
              ),
              onTap: () {
                // TODO: Add exercise detail navigation
              },
            ),
          );
        },
      ),
    );
  }
}
