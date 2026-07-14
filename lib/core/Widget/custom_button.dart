import 'package:flutter/material.dart';

class CustomButten extends StatelessWidget {
  final String? text;
  final VoidCallback? onTap;

  const CustomButten({super.key, this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Color(0xFF2C92E9),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(offset: Offset(0, 4), blurRadius: 10)],
        ),
        child: Center(
          child: Text(
            text ?? 'REGISTER',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
