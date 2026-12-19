import 'package:flutter/material.dart';

class Sebha extends StatefulWidget {
  const Sebha({super.key});

  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> {
  int counter = 0;
  int currentZekr = 0;
  double rotation = 0;
  final List<String> azkar = ["سبحان الله", "الحمد لله", "الله اكبر "];
  void tasbeeh() {
    setState(() {
      counter++;
      rotation += 0.05;
      if (counter == 33) {
        counter = 0;
        currentZekr++;
        if (currentZekr == azkar.length) {
          currentZekr = 0;
        }
      }
    });
  }

  void reset() {
    setState(() {
      counter = 0;
      currentZekr = 0;
      rotation = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                "assets/images/Background.png",
                fit: BoxFit.cover,
              ),
            ),
            //Spacer(),
            SafeArea(
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    //SizedBox(height: 20),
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
                    Text(
                      "سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    //SizedBox(height: 20),
                    Spacer(),
                    SizedBox(
                      width: 340,
                      height: 390,
                      child: Stack(
                        alignment: .topCenter,
                        children: [
                          Image.asset("assets/images/head.png", width: 110),
                          Positioned(
                            top: 60,
                            child: GestureDetector(
                              onTap: tasbeeh,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  AnimatedRotation(
                                    turns: rotation,
                                    duration: Duration(milliseconds: 250),
                                    child: Image.asset(
                                      "assets/images/SebhaBody .png",
                                      width: 310,
                                    ),
                                  ),
                                  SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        Text(
                                          azkar[currentZekr],
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 28,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 12),
                                        Text(
                                          "$counter",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 40,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
