import 'package:extra_class/app_Icon/home_icon.dart';

import 'package:extra_class/custom_card.dart';
import 'package:extra_class/lesson_part.dart';

import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 20),
          CustomCard(
            boxText: "Free",
            buttonText: "Watch Free Demo",
            iconPath: HomeIcon.iconPathBook,
            mainText: "पहले Free Demo देखें!",
            bodyText: "10 मिनट में समझो Full course ",
            passValue: true,

          ),

          SizedBox(height: 20),

          CustomCard(
            boxText: "FRESH COMBO",

            buttonText: "🚀 Start 3-Days Free Trial!",
            iconPath: HomeIcon.iconPathBook,
            mainText: "Complete Learning Pack",
            containerHeight: 340,
            boxWidth: 170,
            bodyText: "एक साथ सीखो, तेजी से बढ़ो! ",
          ),
          SizedBox(height: 20),
          Text(
            "Your Fresh Lessons",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          LessonPartCard(),
          SizedBox(height: 100),
        ],
      ),
    );
  }
}

