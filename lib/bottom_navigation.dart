import 'package:extra_class/color_class.dart';
import 'package:extra_class/q&a_scrren.dart';
import 'package:extra_class/scrrens/home_page.dart';
import 'package:extra_class/scrrens/no_course_scrren.dart';
import 'package:extra_class/scrrens/setting_screen.dart';
import 'package:flutter/material.dart';

class CustomBottomNav extends StatefulWidget {
  @override
  _CustomBottomNavState createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  int selectedIndex = 0;

  List<Map<String, dynamic>> value = [
    {"icon": Icons.home_sharp, "label": "Home"},
    {"icon": Icons.menu_book, "label": "My Course"},
    {"icon": Icons.question_answer, "label": "Q&A"},
    {"icon": Icons.support_agent, "label": "Help"},
  ];

  List<Widget> bottomNavigationWidget = [
    HomePage(),
    NoCourseScrren(),
    QaScrren(),
    SettingScreen (),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBackgroundColour,
      appBar: AppBar(
        backgroundColor: screenBackgroundColour,
        toolbarHeight: 60,
        foregroundColor: Colors.black,
        title: Text("Extra Class App"),
      ),

      body: Stack(
        children: [
          bottomNavigationWidget[selectedIndex],
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 20, left: 25, right: 25),
              child: bottomNavigation(),
            ),
          ),
        ],
      ),
    );
  }

  Widget bottomNavigation() {
    return Container(
      height: 75,

      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      decoration: BoxDecoration(
        color: Color(0xffCBCFDD),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(value.length, (index) {
          final isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: isSelected
                ? SizedBox(
                    height: 70,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          width: 50,

                          duration: Duration(milliseconds: 250),

                          decoration: BoxDecoration(
                            color: Colors.green,

                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            value[index]["icon"],
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        Text(
                          value[index]["label"],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(value[index]["icon"], color: Colors.blue, size: 30),
                      Text(
                        value[index]["label"],
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
          );
        }),
      ),
    );
  }
}

