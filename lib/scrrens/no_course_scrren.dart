
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class NoCourseScrren extends StatelessWidget {
  const NoCourseScrren({super.key});

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 400,
              width: 400,
              child: Lottie.asset(
                "assests/json_file/online study.json",
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "No Course Found",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Course you purchase will appear here",
              style: TextStyle(fontSize: 20, color: Colors.black),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,

                minimumSize: Size(300, 40),
              ),
              child: Text(
                "Explore Course",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),

    );
  }
}

 