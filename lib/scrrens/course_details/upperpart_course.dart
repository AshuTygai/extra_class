import 'package:extra_class/color_class.dart';

import 'package:flutter/material.dart';

import '../../custom_ curriculum_part.dart';
import '../../overview_part.dart';

class UpperpartCourse extends StatelessWidget {
  UpperpartCourse({super.key});

  final List<Map<String, dynamic>> data = [
    {
      "IconData": Icons.access_time,
      "text": "3 years Course",
      "iconColor": Colors.orange,
    },
    {
      "IconData": Icons.menu_book,
      "text": "312 Classes",
      "iconColor": Colors.red,
    },
    {
      "IconData": Icons.people,
      "text": "Doubt-Sessions",
      "iconColor": Colors.black,
    },
    {
      "IconData": Icons.verified,
      "text": "Certified teachers",
      "iconColor": Colors.green,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBackgroundColour,
      appBar: AppBar(
        backgroundColor: screenBackgroundColour,
        title: Text(
          "Subject - English",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          stackPart(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 80,
              width: double.infinity,

              decoration: BoxDecoration(
                color: screenBackgroundColour,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    spreadRadius: 4,
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Center(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    minimumSize: Size(400, 55),
                  ),
                  child: Text(
                    "🚀 Start 3-Day Free Trial !",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget stackPart() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: titlePart()),
          SizedBox(height: 10),
          videoPart(),
          SizedBox(height: 10),
          gridView(),
          SizedBox(height: 20),
          Text(
            "   Overview",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          SizedBox(height: 20),
          OverViewPart(),
          SizedBox(height: 20),
          Text(
            "   3 Year Plan",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          SizedBox(height: 10),
          Center(
            child: Text(
              "  Complete 3-Year Learning Journey 🎯",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 10),
          CustomCurriculumPart(),
          SizedBox(height: 110),
        ],
      ),
    );
  }

  // title part
  Widget titlePart() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 90,
          width: 90,
          decoration: BoxDecoration(
            color: lessonCardColour,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  "EN",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 10),
        Column(
          children: [
            Text(
              "Master English",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),

            Text(
              "Complete Foundation to Advanced",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // video part

  Widget videoPart() {
    return Container(
      height: 120,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: Color(0xffD16EBD),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Free Demo Class",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Fun English Learning",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Watch kids enjoy learning!",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.play_circle, size: 70, color: Colors.blue),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget gridView() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,

        mainAxisSpacing: 10,

        mainAxisExtent: 55,
      ),
      itemCount: 4,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Container(
            width: double.infinity / 2,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: gridContainer(
              iconData: data[index]["IconData"],
              text: data[index]["text"],
              iconColor: data[index]["iconColor"],
            ),
          ),
        );
      },
    );
  }

  Widget gridContainer({
    required IconData iconData,
    required String text,
    required Color iconColor,
  }) {
    return Center(
      child: Row(
        children: [
          SizedBox(width: 10),
          Icon(iconData, size: 20, color: iconColor),
          SizedBox(width: 5),
          Text(text),
        ],
      ),
    );
  }
}
