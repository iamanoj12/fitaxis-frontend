import 'package:flutter/material.dart';
import '../styles.dart';
import 'main_page.dart';

class MotivationPage extends StatelessWidget {
  final String topQuote =
      "!Small steps every day build big confidence.";
  final String bottomQuote =
      "=> Discipline beats motivation – keep going!";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Large image slightly upward
          Align(
            alignment: Alignment(0, -0.1),
            child: Opacity(
              opacity: 1.0,
              child: Image.asset(
                "assets/motivation_bg.png",
                fit: BoxFit.contain,
                width: MediaQuery.of(context).size.width * 1.1,
              ),
            ),
          ),

          // Gradient Overlay (top transparent → bottom darker)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color.fromARGB(0, 92, 89, 89),
                  const Color.fromARGB(
                    255,
                    23,
                    22,
                    22,
                  ).withOpacity(0.7),
                ],
              ),
            ),
          ),

          //  Quotes and Button
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 🔝 Top Quote
              Padding(
                padding: const EdgeInsets.only(
                  top: 80,
                  left: 24,
                  right: 24,
                ),
                child: Text(
                  topQuote,
                  textAlign: TextAlign.center,
                  style: headingStyle.copyWith(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(80, 25, 87, 91),
                    shadows: [
                      Shadow(
                        blurRadius: 2,
                        color: Colors.black87,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                ),
              ),

              //  Bottom Section: Quote + Button
              Padding(
                padding: const EdgeInsets.only(
                  bottom: 60,
                  left: 24,
                  right: 24,
                ),
                child: Column(
                  children: [
                    Text(
                      bottomQuote,
                      textAlign: TextAlign.center,
                      style: headingStyle.copyWith(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(80, 25, 87, 91),
                        shadows: [
                          Shadow(
                            blurRadius: 2,
                            color: Colors.black87,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 40),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: neonGreen,
                        shape: StadiumBorder(),
                        padding: EdgeInsets.symmetric(
                          horizontal: 70,
                          vertical: 13,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MainPage(),
                          ),
                        );
                      },
                      child: Text(
                        "Continue",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
