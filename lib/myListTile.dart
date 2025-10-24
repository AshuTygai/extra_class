import 'package:flutter/material.dart';

class MyListTile extends StatelessWidget {
  const MyListTile({
    super.key,
    required this.tittleText,
    required this.subTittleText,

    required this.imagePath,
    required this.colorContainer,
  });
  final String tittleText;
  final String subTittleText;
  final String imagePath;

  final Color colorContainer;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        height: 70,
        width: 70,

        decoration: BoxDecoration(
          color: colorContainer,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: SizedBox.square(dimension: 40, child: Image.asset(imagePath)),
        ),
      ),
      title: Text(
        tittleText,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
      subtitle: Text(
        subTittleText,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Colors.blue,
        ),
      ),
      trailing: Icon(Icons.arrow_circle_right_rounded, color: Colors.green),
    );
  }
}

