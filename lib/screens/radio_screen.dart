import 'package:flutter/material.dart';
import 'package:islami/widgets/radio_card.dart';

class RadioScreen extends StatelessWidget {
  const RadioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
      
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/back3.png"),
            fit: .cover,
          ),
        ),
        child: DefaultTabController(
          length: 2,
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

              SizedBox(height: 20),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                height: 50,
                //color: Colors.black,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  
                  image: DecorationImage(
                    image: AssetImage("assets/images/back3.png"),
                    
                  ),
                  borderRadius: .circular(20),
                ),
                child: TabBar(
                  indicator: BoxDecoration(
                    color: Color(0xffE2BE7F),
                    borderRadius: .circular(20),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.white,
                  dividerColor: Colors.transparent,
                  labelStyle: TextStyle(fontSize: 16,fontWeight: .w600),
                  tabs: [
                    Tab(text: "Radio"),
                    Tab(text: "Reciters"),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: TabBarView(
                  children: [
                    SingleChildScrollView(
                      child: Column(children: [
                        RadioCard(title: "Radio Ibrahim Al-Akdar"),
                        RadioCard(title: "Radio Al-Qaria Yassen"),
                        RadioCard(title: "Radio Ahmed Al-Trabulsi"),
                        RadioCard(title: "Radio Addokali Mohammed Alalim"),
                      ],
                      ),
                    ),
                    ListView(
                      children: [
                        RadioCard(title: "Ibrahim Al-Akdar"),
                        RadioCard(title: " Al-Qaria Yassen"),
                        RadioCard(title: " Ahmed Al-Trabulsi"),
                        RadioCard(title: " Addokali Mohammed Alalim"),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
