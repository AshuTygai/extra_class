import 'package:extra_class/app_Icon/home_icon.dart';
import 'package:extra_class/color_class.dart';
import 'package:extra_class/scrrens/course_details/upperpart_course.dart';
import 'package:flutter/material.dart';

class LessonPartCard extends StatelessWidget {
  LessonPartCard({super.key});

  final List<Map<String, dynamic>> itemContent = [
    {
      "imagePath": HomeIcon.iconEnglish,
      "boxLesson": "English",
      "body": "Fresh Start",
    },

    {
      "imagePath": HomeIcon.iconMath,
      "boxLesson": "Math",
      "body": "Ready to Go",
    },

    {
      "imagePath": HomeIcon.iconComputer,
      "boxLesson": "Computer",
      "body": "Let's Begin",
    },

    {
      "imagePath": HomeIcon.iconDemo,
      "boxLesson": "Demo",
      "body": "Watch Now",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return
       GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: 4,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => UpperpartCourse())) ;
            },
            child: mainPart(
              image: itemContent[index]["imagePath"],
              lessonName: itemContent[index]["boxLesson"],
              body: itemContent[index]["body"],
            ),
          );
        });
        }


  Widget mainPart({
    required String image,
    required String lessonName,
    required String body,
  }) {
    return Center(
      child: Container(
        height: 190,
        width: 190,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(blurRadius: 8, spreadRadius: 4, color: Colors.black12),
          ],
        ),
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
            Text(
              body,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

