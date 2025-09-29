import 'package:flutter/material.dart';
import '../styles.dart';

class ChatbotPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chatbot 🤖", style: headingStyle)),
      body: Center(
        child: Text(
          "Chatbot integration coming soon!",
          style: optionStyle.copyWith(fontSize: 18),
        ),
      ),
    );
  }
}
