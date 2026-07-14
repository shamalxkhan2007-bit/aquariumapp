import 'package:aquariumapp/core/Widget/Mainfram_widget.dart';
import 'package:aquariumapp/core/Widget/backarrow_button.dart';
import 'package:aquariumapp/core/Widget/custom_button.dart';
import 'package:aquariumapp/core/Widget/custom_text_field.dart';
import 'package:aquariumapp/view/login_page.dart';
import 'package:flutter/material.dart';

class ForgetPage extends StatelessWidget {
  const ForgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Mainfram(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: ListView(
            children: [
              BackarrowButton(),
              SizedBox(height: 14),
              Text(
                'Forgot Password?',
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 32),
              customTextField(text: 'Enter your email address'),
              SizedBox(height: 14),
              Text(
                '* We will send you a message to set or reset your new password',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 70),
              CustomButten(
                text: 'subtim',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return LoginPage();
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
