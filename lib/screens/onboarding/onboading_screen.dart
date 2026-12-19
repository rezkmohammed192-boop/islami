import 'package:flutter/material.dart';
import 'package:islami/screens/onboarding/onboarding_screen1.dart';

class OnboadingScreen extends StatelessWidget {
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
              Image.asset("assets/images/Frame 1.png", width: 390, height: 350),
              //SizedBox(height: 25),
              Spacer(),
              Text(
                "Welcome To Islmi App",
                style: TextStyle(
                  color: Color(0xffE2BE7F),
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              //SizedBox(height: 20),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildDot(true),
                  buildDot(false),
                  buildDot(false),
                  buildDot(false),
                  buildDot(false),
                ],
              ),
              SizedBox(height: 25),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => OnboadingScreen1()),
                    );
                  },
                  child: Text(
                    "Next",
                    style: TextStyle(color: Color(0xffFFD482), fontSize: 18),
                  ),
                ),
              ),
              SizedBox(height: 15),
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
