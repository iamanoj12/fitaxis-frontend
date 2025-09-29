import 'dart:convert';
import 'package:http/http.dart' as http;

class DietMLService {
  static const String _baseUrl = "http://10.0.2.2:5000";
  //  Android Emulator → 10.0.2.2
  //  iOS Simulator → 127.0.0.1
  //  Real Device → your PC IP

  static Future<String> getPlan({
    required String food,
    required int calories,
    required String allergy,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$_baseUrl/generate_diet"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "food": food,
          "calories": calories,
          "allergy": allergy,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["plan"] ?? "No plan generated.";
      } else {
        return "Error: ${response.statusCode}";
      }
    } catch (e) {
      //  Dummy fallback if backend not running
      return "Here is your personalized diet plan:\n\n"
          "Food: $food\n"
          "Calories: $calories kcal\n"
          "Allergy: $allergy\n\n"
          "(Dummy plan: backend not connected)";
    }
  }
}
