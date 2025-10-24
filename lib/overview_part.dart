import 'package:flutter/material.dart';

class OverViewPart extends StatelessWidget {
  const OverViewPart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children : [
        Container(
          height: 120,
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Color(0xffFDFCE9),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 10),
              Text(
                "🚀 6-Semester Learning Progression",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              // yha put krna h
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  learningProgessBoxPart(
                    text: "Foundation Year",
                    numberText: "1",
                    numberText2: "2",
                    color: Colors.pinkAccent,
                  ),
                  learningProgessBoxPart(
                    text: "Skill Building",
                    numberText: "3",
                    numberText2: "4",
                    color: Colors.blue,
                  ),
                  learningProgessBoxPart(
                    text: "Advanced Level",
                    numberText: "5",
                    numberText2: "6",
                    color: Colors.green,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        parentBox(
          iconData: Icons.favorite,
          color: Colors.red,
          text: "Why Parents Choose Us",
          boxColor: Color(0xffE6FCE8),
        ),

        SizedBox(height: 20),
        parentBox(
          iconData: Icons.emoji_events,
          text: "Course Completion Benefits",
          color: Colors.blue,
          boxColor: Color(0xffFBEFD4),
        ),

      ]
    );
  }

  Widget learningProgessBoxPart({
    required String text,
    required String numberText,
    required String numberText2,
    required Color color,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Text(
                  numberText,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(width: 4),
            Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Text(
                  numberText2,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),

        // chle done h nice h great h okay h perfect h
        Text(text, style: TextStyle(fontWeight: FontWeight.bold)),


      ],
    );
  }


  Widget parentBox({
    required IconData iconData,
    required String text,
    required Color color,
    required Color boxColor,
  }) {
    return Container(
      height: 180,
      width: double.infinity,

      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: boxColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(width: 5),
              Icon(iconData, color: color),
              SizedBox(width: 5),
              Text(
                text,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.lightBlueAccent,
                ),
              ),
            ],
          ),
          textParentBox(
            dataText: "   • Expert teachers trained specifically for kids",
          ),
          textParentBox(
            dataText: "   • Fun activities, games और interactive learning",
          ),
          textParentBox(dataText: "   • Regular progress reports for parents"),
          textParentBox(dataText: "   • Safe online environment for children"),
        ],
      ),
    );
  }


  Widget textParentBox({required String dataText}) {
    return Text(
      dataText,
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }


}

