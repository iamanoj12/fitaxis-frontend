import 'package:flutter/material.dart';
import '../styles.dart';

class BMICalculatorPage extends StatefulWidget {
  @override
  _BMICalculatorPageState createState() => _BMICalculatorPageState();
}

class _BMICalculatorPageState extends State<BMICalculatorPage> {
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  String _result = "";

  void _calculateBMI() {
    final height = double.tryParse(heightController.text);
    final weight = double.tryParse(weightController.text);

    if (height == null ||
        weight == null ||
        height <= 0 ||
        weight <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(" Please enter valid height and weight"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    //  Formula: BMI = weight (kg) / [height (m)]^2
    final bmi = weight / ((height / 100) * (height / 100));

    String status;
    if (bmi < 18.5) {
      status = "Underweight";
    } else if (bmi < 24.9) {
      status = "Normal";
    } else if (bmi < 29.9) {
      status = "Overweight";
    } else {
      status = "Obese";
    }

    setState(() {
      _result = "Your BMI is ${bmi.toStringAsFixed(1)} ($status)";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BMI Calculator", style: headingStyle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Text("Enter your height (cm)", style: headingStyle),
            SizedBox(height: 10),
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "e.g. 170",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Enter your weight (kg)", style: headingStyle),
            SizedBox(height: 10),
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "e.g. 65",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: neonGreen,
                shape: StadiumBorder(),
                padding: EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: _calculateBMI,
              child: Text(
                "Calculate",
                style: TextStyle(color: Colors.black),
              ),
            ),
            if (_result.isNotEmpty) ...[
              SizedBox(height: 30),
              Center(
                child: Text(
                  _result,
                  style: optionStyle.copyWith(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
