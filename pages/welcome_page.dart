import 'package:flutter/material.dart';
import '../styles.dart';
import 'gender_page.dart';

class WelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.5, // keep background dimmed for contrast
            child: Image.asset(
              "assets/welcome_bg.jpg",
              fit: BoxFit.cover,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Big bold title & subtitle
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 30,
                    right: 30,
                    bottom: 80,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "BUILD",
                          style: headingStyle.copyWith(
                            fontSize: 48,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 4,
                                color: Colors.black54,
                                offset: Offset(2, 2),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          "CONFIDENCE.",
                          style: headingStyle.copyWith(
                            fontSize: 48,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 4,
                                color: Colors.black54,
                                offset: Offset(2, 2),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Small Steps, Big Changes",
                          style: headingStyle.copyWith(
                            fontSize: 24,
                            fontWeight:
                                FontWeight.bold, //  bold subtitle
                            color: const Color.fromARGB(
                              255,
                              57,
                              54,
                              54,
                            ), // matches button
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Start button (unchanged, centered bottom)
              Padding(
                padding: const EdgeInsets.only(bottom: 60),
                child: Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: neonGreen,
                      shape: StadiumBorder(),
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => GenderPage(),
                        ),
                      );
                    },
                    child: Text(
                      "Start",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
