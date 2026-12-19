import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class InactiveVarBarIcon extends StatelessWidget {
  String iconName;
  InactiveVarBarIcon({required this.iconName});
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons/$iconName.svg',
      height: 28,
      width: 28,
      fit: BoxFit.scaleDown,
    );
  }
}
