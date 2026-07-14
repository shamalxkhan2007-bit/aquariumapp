import 'package:aquariumapp/core/Widget/Mainfram_widget.dart';
import 'package:aquariumapp/core/Widget/backarrow_button.dart';
import 'package:aquariumapp/core/Widget/custom_button.dart';
import 'package:aquariumapp/core/Widget/custom_text_field.dart';
import 'package:aquariumapp/core/Widget/social_butten.dart';
import 'package:aquariumapp/core/app_assets.dart';
import 'package:aquariumapp/core/app_color.dart';

import 'package:aquariumapp/view/login_page.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Mainfram(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: ListView(
            children: [
              BackarrowButton(),
              Text(
                'Create an Account',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 50,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 18),
              customTextField(text: 'Username or Email', icon: Icons.person),
              SizedBox(height: 31),
              customTextField(text: 'Password', icon: Icons.visibility),
              SizedBox(height: 31),
              customTextField(text: 'Confirm Password', icon: Icons.visibility),
              SizedBox(height: 36),
              CustomButten(
                text: 'Create Account',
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
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: Divider(thickness: 1, color: Colors.white)),
                  Text('OR Login with'),
                  Expanded(child: Divider(thickness: 1, color: Colors.white)),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialButten(image: AppAssets.facebook),
                  SizedBox(width: 20),
                  SocialButten(image: AppAssets.apple),
                  SizedBox(width: 20),
                  SocialButten(image: AppAssets.google),
                ],
              ),
              SizedBox(height: 50),
              Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Already have an account ",
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                      TextSpan(
                        text: "Login",
                        style: TextStyle(
                          color: AppColor.darkBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
