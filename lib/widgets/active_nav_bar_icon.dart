import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ActiveNavBarIcon extends StatelessWidget {
  String iconName;
  ActiveNavBarIcon({required this.iconName});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6,horizontal: 12),
      decoration: BoxDecoration(
        color: Color(0xff202020).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(66)
      ),
      child: SvgPicture.asset(
        'assets/icons/$iconName.svg',
        height: 22,
        width: 22,
        fit: BoxFit.scaleDown,
        colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
      ),
    );
  }
}
