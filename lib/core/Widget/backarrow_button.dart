import 'package:aquariumapp/core/app_color.dart';
import 'package:flutter/material.dart';

class BackarrowButton extends StatelessWidget {
  const BackarrowButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: AppColor.darkBlue64,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(Icons.arrow_back_ios, size: 30),
        ),
      ),
    );
  }
}
