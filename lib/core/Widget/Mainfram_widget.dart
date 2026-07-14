import 'package:aquariumapp/core/app_color.dart';
import 'package:flutter/material.dart';

class Mainfram extends StatelessWidget {
  final Widget child;
  const Mainfram({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColor.darkBlue, AppColor.darkBlue41, AppColor.darkBlue64],
          begin: AlignmentGeometry.topEnd,
          // end: AlignmentGeometry,
        ),
      ),
      child: child,
    );
  }
}
