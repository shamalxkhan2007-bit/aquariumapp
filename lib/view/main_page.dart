import 'package:aquariumapp/core/Widget/Mainfram_widget.dart';
import 'package:aquariumapp/core/Widget/custom_text_field.dart';
import 'package:aquariumapp/core/app_assets.dart';
import 'package:aquariumapp/core/app_color.dart';
import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Mainfram(
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColor.whiteColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.menu),
                    Row(
                      children: [
                        Icon(Icons.shopping_cart),

                        SizedBox(width: 12),
                        Icon(Icons.notifications),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Container(
                height: 150,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(10),
                ),

                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(10),
                  child: Image.asset(AppAssets.image1, fit: BoxFit.cover),
                ),
              ),
            ),
            SizedBox(height: 20),
            customTextField(text: 'search'),
          ],
        ),
      ),
    );
  }
}
