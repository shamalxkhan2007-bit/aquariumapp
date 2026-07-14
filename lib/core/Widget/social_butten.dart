import 'package:flutter/material.dart';

class SocialButten extends StatelessWidget {
  final String? image;

  const SocialButten({super.key, this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 10,
            color: Colors.black.withOpacity(0.7),
          ),
        ],
      ),
      child: Image.asset(image ?? 'assets/facebook.png', height: 20, width: 18),
    );
  }
}
