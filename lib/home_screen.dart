import 'package:flutter/material.dart';
import 'package:islami/screens/quran.dart';
import 'package:islami/screens/radio_screen.dart';
import 'package:islami/screens/sebha.dart';
import 'package:islami/widgets/active_nav_bar_icon.dart';
import 'package:islami/widgets/inactive_var_bar_icon.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName1 = '/home';
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final List<Widget> screens = [Container(), Container(),Sebha(),RadioScreen(),Container()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          currentIndex = index;
          setState(() {});
        },
        backgroundColor: Color(0xffE2BE7F),
        type: .fixed,
        showUnselectedLabels: false,
        selectedItemColor: Color(0xff202020),
        items: [
          BottomNavigationBarItem(
            icon: InactiveVarBarIcon(iconName: 'vector1'),
            activeIcon: ActiveNavBarIcon(iconName: 'vector1'),
            label: 'Quran',
          ),
          BottomNavigationBarItem(
            icon: InactiveVarBarIcon(iconName: 'vector2'),
            activeIcon: ActiveNavBarIcon(iconName: 'vector2'),
            label: 'Quran',
          ),
          BottomNavigationBarItem(
            icon: InactiveVarBarIcon(iconName: 'vector3'),
            activeIcon: ActiveNavBarIcon(iconName: 'vector3'),
            label: 'Sebha',
          ),
          BottomNavigationBarItem(
            icon: InactiveVarBarIcon(iconName: 'vector4'),
            activeIcon: ActiveNavBarIcon(iconName: 'vector4'),
            label: 'Radio',
          ),
          BottomNavigationBarItem(
            icon: InactiveVarBarIcon(iconName: 'vector5'),
            activeIcon: ActiveNavBarIcon(iconName: 'vector5'),
            label: 'Quran',
          ),
        ],
      ),
    );
  }
}
