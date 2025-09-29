import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../styles.dart';
import 'bodytype_page.dart';

class WeightPage extends StatefulWidget {
  final int age;
  final double height;

  WeightPage({required this.age, required this.height});

  @override
  State<WeightPage> createState() => _WeightPageState();
}

class _WeightPageState extends State<WeightPage> {
  final controller = TextEditingController();
  final focusNode = FocusNode();
  String result = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 300), () {
        FocusScope.of(context).requestFocus(focusNode);
        SystemChannels.textInput.invokeMethod('TextInput.show');
      });
    });
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  void _calculateBMI(double weight) {
    final height = widget.height;
    if (weight > 0 && height > 0) {
      final bmi = weight / ((height / 100) * (height / 100));
      setState(() {
        result = "Your BMI is ${bmi.toStringAsFixed(1)}";
      });
    }
  }

  void _continue() {
    if (controller.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please enter your weight"),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      final weight = double.tryParse(controller.text);
      if (weight == null || weight <= 10 || weight > 500) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Enter a valid weight in kg"),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        _calculateBMI(weight);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BodyTypePage(
              age: widget.age,
              height: widget.height,
              weight: weight,
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: progressIndicator(
              4,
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
            Text("How much do you weigh?", style: headingStyle),
            const SizedBox(height: 50),

            TextField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "0",
                hintStyle: TextStyle(
                  fontSize: 60,
                  color: Colors.grey,
                ),
              ),
              onSubmitted: (_) => _continue(),
            ),

            Text(
              "kg",
              style: TextStyle(fontSize: 20, color: Colors.black54),
            ),

            if (result.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(result, style: optionStyle),
            ],

            const Spacer(),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: neonGreen,
                  padding: EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                ),
                onPressed: _continue,
                child: Text(
                  "Continue",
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
