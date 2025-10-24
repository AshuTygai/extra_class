import 'dart:async';

import 'package:extra_class/color_class.dart';
import 'package:extra_class/logIn.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScrren extends StatefulWidget {
  const SplashScrren({super.key});

  @override
  State<SplashScrren> createState() => _SplashScrrenState();
}

class _SplashScrrenState extends State<SplashScrren> {
  
  @override
  void initState() {
    Timer(Duration(seconds: 3 ), (){
      Navigator.push(context, MaterialPageRoute(builder: (context)=> Login()));
    }) ;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBackgroundColour,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(
              "Extra_class",
              style: GoogleFonts.cabin(
                fontWeight: FontWeight.bold,
                fontSize: 35,
              ),
            ),
            SizedBox(height: 10,),
            Text(
              "Powered by Delta",
              style: GoogleFonts.cabin(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
