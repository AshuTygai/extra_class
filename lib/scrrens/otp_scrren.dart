import 'package:extra_class/bottom_navigation.dart';
import 'package:extra_class/color_class.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xff22c55e),
      body: Column(children: [FirstPart(), SecondPart()]),
    );
  }
}

class FirstPart extends StatelessWidget {
  const FirstPart({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 150,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 90),
          CommonFirstPartText(textString: "Almost There!", fontSize: 20),
          CommonFirstPartText(
            textString: "Please Enter OTP sent on 8221859558",
            fontSize: 15,
          ),
        ],
      ),
    );
  }
}

class SecondPart extends StatelessWidget {
  const SecondPart({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: const BoxDecoration(
          color: screenBackgroundColour,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: const SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CommonTextField(),
                  SizedBox(width: 5),
                  CommonTextField(),
                  SizedBox(width: 5),
                  CommonTextField(),
                  SizedBox(width: 5),
                  CommonTextField(),
                  SizedBox(width: 5),
                  CommonTextField(),
                  SizedBox(width: 5),
                  CommonTextField(),
                ],
              ),

              SizedBox(height: 30),

              CommonElevatedButton(),
            ],
          ),
        ),
      ),
    );
  }
}

class CommonFirstPartText extends StatelessWidget {
  const CommonFirstPartText({
    super.key,
    required this.textString,
    required this.fontSize,
  });

  final String textString;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      textString,
      style: TextStyle(
        fontSize: fontSize,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class CommonOtpField extends StatelessWidget {
  const CommonOtpField({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: 64,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: const CommonTextField(),
      ),
    );
  }
}

class CommonTextField extends StatelessWidget {
  const CommonTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 68,
      child: TextField(
        textAlign: TextAlign.center,
        onChanged: (value) {
          if (value.length == 1) {
            FocusScope.of(context).nextFocus();
          }
        },
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        keyboardType: TextInputType.phone,
        maxLength: 1,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.all(15),
          filled: true,

          counterText: "",
          fillColor: Colors.grey.shade300,
          border: InputBorder.none,
        ),
      ),
    );
  }

  //  elevated button bna leta hu okay h sahi h nice h good h
}

class CommonElevatedButton extends StatelessWidget {
  const CommonElevatedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CustomBottomNav()),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        fixedSize: Size(400, 50),
      ),
      child: const Text(
        "Continue",
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

