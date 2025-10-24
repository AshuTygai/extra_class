import 'package:extra_class/app_Icon/home_icon.dart';
import 'package:extra_class/color_class.dart';
import 'package:extra_class/myListTile.dart';
import 'package:flutter/material.dart';

class MySubjectPage extends StatelessWidget {
  const MySubjectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBackgroundColour,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 60),
          Text(
            "   My Subject",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
          ),
          SizedBox(height: 30),
          MyListTile(
            tittleText: "English Class",
            subTittleText: "Reading | Writing | Speaking",
            imagePath: HomeIcon.iconEnglish,
            colorContainer: Colors.transparent,
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Divider(thickness: 1, color: Colors.grey.shade400),
          ),

          MyListTile(
            tittleText: "Math Class",
            subTittleText: "Learn Math Step by Step",
            imagePath: HomeIcon.iconMath,
            colorContainer: Color(0xffE8F5E8),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Divider(thickness: 1, color: Colors.grey.shade400),
          ),
          MyListTile(
            tittleText: "Computer Class",
            subTittleText: "Basics of Computer & Coding",
            imagePath: HomeIcon.iconComputer,
            colorContainer: Colors.transparent,
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Divider(thickness: 1, color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }
}
