import 'package:extra_class/app_Icon/home_icon.dart';
import 'package:flutter/material.dart';

import 'color_class.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.boxText,
    required this.buttonText,
    required this.mainText,
    required this.bodyText,
    required this.iconPath,
    this.passValue = false,
    this.boxWidth = 100,
    this.containerHeight = 450,
  });
  final String boxText;
  final  double containerHeight;
  final  double boxWidth;
  final bool passValue;
  final String iconPath;
  final String mainText;
  final String bodyText;
  final String buttonText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          height: containerHeight, // 450

          width: double.infinity,

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                SizedBox(height: 10),
                box(text: boxText),
                SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 35,

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(iconPath),
                      SizedBox(width: 10),
                      text(text: mainText, fontSize: 23),
                    ],
                  ),
                ),
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    text(text: bodyText, fontSize: 18, color: Colors.grey),
                  ],
                ),

                SizedBox(height: 10),
                passValue
                    ? Container(
                        height: 220,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.greenAccent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      )
                    : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        mainPart(
                          image: HomeIcon.iconEnglish,
                          lessonName: "English",
                        ),

                        mainPart(
                          image: HomeIcon.iconMath,
                          lessonName: "Math",
                        ),

                        mainPart(
                          image: HomeIcon.iconComputer,
                          lessonName: "Computer",
                        ),
                      ],
                    ),
                SizedBox(height: 20),
                Center(child: button(buttonText: buttonText)),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // parts of widget

  Widget box({required String text}) {
    return Container(
      height: 30,
      width: boxWidth,
      decoration: BoxDecoration(
        color: Color(0xffE2A226),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }

  Widget text({
    required String text,
    Color color = Colors.black,
    double fontSize = 18,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // button

  Widget button({required String buttonText}) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColour,
        minimumSize: Size(300, 55),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Text(
        buttonText,
        style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget mainPart({required String image, required String lessonName}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 70,
            width: 70,

            decoration: BoxDecoration(
              color: lessonCardColour,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: SizedBox(
                height: 40,
                width: 40,

                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
          ),
          SizedBox(height: 10),
          Text(
            lessonName,
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
