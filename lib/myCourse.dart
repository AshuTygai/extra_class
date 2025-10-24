import 'package:extra_class/app_Icon/home_icon.dart';
import 'package:extra_class/color_class.dart';
import 'package:extra_class/mySubjectPage.dart';
import 'package:flutter/material.dart';

class Mycourse extends StatelessWidget {
  const Mycourse({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBackgroundColour,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 60),
          Text(
            "    My Course",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
          ),
          SizedBox(height: 30),
          InkWell(
            onTap: (){
             Navigator.push(context, MaterialPageRoute(builder: (context)=> MySubjectPage()));
            },
            child: Row(
              children: [
                SizedBox(width: 20),

                Container(
                  height: 70,
                  width: 70,

                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: SizedBox.square(
                      dimension: 40,
                      child: Image.asset(HomeIcon.iconPathBook),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Complete Pack",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),

                    Text(
                      "Subject : English , Math & Computer",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 30,),
                Icon(Icons.arrow_circle_right_rounded , color: Colors.green,),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

