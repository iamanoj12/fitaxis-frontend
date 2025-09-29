import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../styles.dart';
import 'main_page.dart';
import 'diet_page.dart';

class DietResultPage extends StatefulWidget {
  final String? plan;

  DietResultPage({this.plan});

  @override
  _DietResultPageState createState() => _DietResultPageState();
}

class _DietResultPageState extends State<DietResultPage> {
  String _plan = "";

  @override
  void initState() {
    super.initState();
    _loadPlan();
  }

  Future<void> _loadPlan() async {
    if (widget.plan != null && widget.plan!.isNotEmpty) {
      setState(() {
        _plan = widget.plan!;
      });
    } else {
      final prefs = await SharedPreferences.getInstance();
      final savedPlan = prefs.getString("diet_plan") ?? "";
      setState(() {
        _plan = savedPlan;
      });
    }
  }

  Future<void> _resetPlan(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("diet_food");
    await prefs.remove("diet_calories");
    await prefs.remove("diet_allergy");
    await prefs.remove("diet_plan");

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => DietPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => MainPage()),
        );
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("Your Diet Plan", style: headingStyle),
          automaticallyImplyLeading: false,
        ),
        body: _plan.isEmpty
            ? Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(20.0),
                child: SingleChildScrollView(
                  child: Text(
                    _plan,
                    style: optionStyle.copyWith(fontSize: 18),
                  ),
                ),
              ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(
            20,
            10,
            20,
            40,
          ), // ⬅️ lifted up
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Back to Main button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: neonGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 6,
                  padding: EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 32,
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => MainPage()),
                  );
                },
                child: Text(
                  "Back to Main",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 18),

              // Reset Diet Plan button
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.red, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 32,
                  ),
                ),
                onPressed: () => _resetPlan(context),
                child: Text(
                  "Reset Diet Plan",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
