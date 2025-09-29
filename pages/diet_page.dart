import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../styles.dart';
import 'diet_ml_service.dart';
import 'diet_result_page.dart';

class DietPage extends StatefulWidget {
  @override
  State<DietPage> createState() => _DietPageState();
}

class _DietPageState extends State<DietPage> {
  final calorieController = TextEditingController();
  final focusNode = FocusNode();
  int currentStep = 0; // 0 = food, 1 = calorie, 2 = allergy
  String selectedFood = "";
  String selectedAllergy = "";

  @override
  void initState() {
    super.initState();
    _checkSavedDiet();
    calorieController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    calorieController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  // If diet already saved, skip questions
  Future<void> _checkSavedDiet() async {
    final prefs = await SharedPreferences.getInstance();
    final savedPlan = prefs.getString("diet_plan");
    if (savedPlan != null && savedPlan.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => DietResultPage(plan: savedPlan),
        ),
      );
    }
  }

  //  Generate plan via ML service (real or dummy)
  Future<void> _generatePlan() async {
    final calories = int.tryParse(calorieController.text) ?? 0;

    final result = await DietMLService.getPlan(
      food: selectedFood,
      calories: calories,
      allergy: selectedAllergy,
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("diet_food", selectedFood);
    await prefs.setInt("diet_calories", calories);
    await prefs.setString("diet_allergy", selectedAllergy);
    await prefs.setString("diet_plan", result);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => DietResultPage(plan: result)),
    );
  }

  // Step 1: Food preference
  Widget _foodStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Which food do you prefer?", style: headingStyle),
        SizedBox(height: 12),
        _foodOption("Vegetarian"),
        _foodOption("Non-Vegetarian"),
      ],
    );
  }

  Widget _foodOption(String text) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: ListTile(
        title: Text(text, style: optionStyle),
        onTap: () {
          setState(() {
            selectedFood = text;
            currentStep = 1;
            Future.delayed(Duration(milliseconds: 300), () {
              focusNode.requestFocus();
            });
          });
        },
      ),
    );
  }

  // Step 2: Calorie input
  Widget _calorieStep(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 30),
        Text(
          "How much calorie do you consume daily?",
          style: headingStyle,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: 120,
              child: TextField(
                controller: calorieController,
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
                    color: Colors.grey,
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
          onPressed: () {
            if (calorieController.text.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Please enter your daily calories"),
                  backgroundColor: Colors.red,
                ),
              );
              return;
            }

            final calories = int.tryParse(calorieController.text);
            if (calories == null ||
                calories < 1000 ||
                calories > 15000) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "Calories must be between 1000 and 15000",
                  ),
                  backgroundColor: Colors.red,
                ),
              );
              return;
            }

            setState(() {
              currentStep = 2;
            });
          },
          child: Text(
            "Continue",
            style: TextStyle(color: Colors.black),
          ),
        ),
      ],
    );
  }

  // Step 3: Allergy selection
  Widget _allergyStep() {
    final allergies = ["Gluten", "Dairy", "None"];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Are you allergic to something?", style: headingStyle),
        SizedBox(height: 12),
        ...allergies.map((e) => _allergyOption(e)).toList(),
        SizedBox(height: 20),
        if (selectedAllergy.isNotEmpty)
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: neonGreen,
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 15,
              ),
            ),
            onPressed: _generatePlan,
            child: Text(
              "Generate Diet Plan",
              style: TextStyle(color: Colors.black),
            ),
          ),
      ],
    );
  }

  Widget _allergyOption(String text) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: ListTile(
        title: Text(text, style: optionStyle),
        trailing: selectedAllergy == text
            ? Icon(
                Icons.check_circle,
                color: const Color.fromARGB(255, 105, 125, 271),
              )
            : null,
        onTap: () {
          setState(() {
            selectedAllergy = text;
          });
        },
      ),
    );
  }

  Future<bool> _onWillPop() async {
    if (currentStep > 0) {
      setState(() {
        currentStep -= 1;
      });
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(title: Text("Diet", style: headingStyle)),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              if (currentStep == 0) _foodStep(),
              if (currentStep == 1) _calorieStep(context),
              if (currentStep == 2) _allergyStep(),
            ],
          ),
        ),
      ),
    );
  }
}
