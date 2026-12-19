import 'package:flutter/material.dart';
import 'package:islami/home_screen.dart';
import 'package:islami/screens/onboarding/onboading_screen.dart';
import 'package:islami/screens/onboarding/onboarding_screen2.dart';
import 'package:islami/screens/onboarding/onboardings_screen3.dart';

class OnboadingScreen4 extends StatelessWidget {
  static const String routeName = '/onboardingScreen';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 20),
              SizedBox(
                width: 220,
                height: 90,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      "assets/images/Mosque.png",
                      fit: BoxFit.contain,
                    ),
                    Positioned(
                      bottom: 0,
                      child: Image.asset(
                        "assets/images/Islami.png",
                        width: 110,
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Image.asset(
                "assets/images/radiopng.png",
                width: 390,
                height: 350,
              ),
              //SizedBox(height: 25),
              Spacer(),
              Text(
                "Holy Quran Radio ",
                style: TextStyle(
                  color: Color(0xffE2BE7F),
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              //SizedBox(height: 20),
              Spacer(),
              Text(
                " You can listen to the Holy Quran Radio \nthrough the application for free and easily",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xffE2BE7F),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildDot(false),
                  buildDot(false),
                  buildDot(false),
                  buildDot(false),
                  buildDot(true),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          MaterialPageRoute(builder: (_) => OnboadingScreen3()),
                        );
                      },
                      child: Text(
                        "Back",
                        style: TextStyle(
                          color: Color(0xffFFD482),
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 190),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: TextButton(
                      onPressed: () {
                         Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) =>HomeScreen()),
                        );
                      },
                      child: Text(
                        "Next",
                        style: TextStyle(
                          color: Color(0xffFFD482),
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              //SizedBox(width: 30,),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDot(bool active) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4),
      width: active ? 22 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? Color(0xffFFD482) : Colors.white24,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
