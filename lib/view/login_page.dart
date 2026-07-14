import 'package:aquariumapp/core/Widget/Mainfram_widget.dart';
import 'package:aquariumapp/core/Widget/backarrow_button.dart';
import 'package:aquariumapp/core/Widget/custom_button.dart';
import 'package:aquariumapp/core/Widget/custom_text_field.dart';
import 'package:aquariumapp/core/Widget/social_butten.dart';
import 'package:aquariumapp/core/app_assets.dart';
import 'package:aquariumapp/core/app_color.dart';
import 'package:aquariumapp/view/forget_page.dart';
import 'package:aquariumapp/view/main_page.dart';
import 'package:aquariumapp/view/register_page.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Mainfram(
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            BackarrowButton(),
            Text(
              'Welcome Back!',
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 20),
            customTextField(),
            SizedBox(height: 27),

            customTextField(text: 'Enter Password', icon: Icons.visibility),

            SizedBox(height: 10),

            Align(
              alignment: AlignmentGeometry.topRight,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ForgetPage();
                      },
                    ),
                  );
                },
                child: Text(
                  'Forgot Password?',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            SizedBox(height: 22),
            CustomButten(
              text: 'Login',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return MainPage();
                    },
                  ),
                );
              },
            ),
            SizedBox(height: 20),

            Row(
              children: [
                Expanded(child: Divider(thickness: 1, color: Colors.white)),
                Text('OR Login with'),
                Expanded(child: Divider(thickness: 1, color: Colors.white)),
              ],
            ),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SocialButten(),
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
                      text: "Don't have an account? ",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    TextSpan(
                      text: "Register Now",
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
                              builder: (context) => RegisterPage(),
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
    );
  }
}
