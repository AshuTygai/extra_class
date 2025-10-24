
import 'package:flutter/material.dart';

import 'custom_ curriculum_part.dart';

class SecondTabBar extends StatelessWidget {
  const SecondTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return
       Column(
        children: [
          SizedBox(height: 100),

          SizedBox(height: 10),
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

          CustomCurriculumPart(),
        ],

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
}
