import 'package:flutter/material.dart';
import 'package:islami/home_screen.dart';
import 'package:islami/screens/onboarding/onboading_screen.dart';

void main() {
  runApp(IslamiApp());
}

class IslamiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes:{
       
      OnboadingScreen.routeName:(_) => OnboadingScreen(),
      } ,
      initialRoute:OnboadingScreen.routeName ,
    );
  }
}