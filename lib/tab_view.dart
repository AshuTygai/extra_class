import 'package:flutter/material.dart';

class TabView extends StatelessWidget {
  TabView({super.key});
  final List<Map<String, dynamic>> data = [
    {
      "IconData": Icons.record_voice_over,
      "color": Colors.green,
      "textString": "Speak English fluently and confidently",
    },
    {
      "IconData": Icons.menu_book,
      "color": Colors.red,
      "textString": "Read and understand English books independently",
    },
    {
      "IconData": Icons.create,
      "color": Colors.black,
      "textString": "Write stories, essays and letters perfectly",
    },
    {
      "IconData": Icons.mic,
      "color": Colors.blue,
      "textString": " Present and perform in English without fear",
    },
    {
      "IconData": Icons.campaign,
      "color": Colors.pink,
      "textString": "Master grammar rules and sentence structure",
    },
    {
      "IconData": Icons.star,
      "color": Colors.yellow,
      "textString": "Build strong vocabulary",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListView.builder(
          itemCount: data.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return Column(
              children: [
                SizedBox(height: 10),
                buildOverviewTabBar(
                  iconData: data[index]["IconData"],
                  textString: data[index]["textString"],
                  color: data[index]["color"],
                ),
              ],
            );
          },
        ),
        SizedBox(height: 10),
        parentBox(
          iconData: Icons.favorite,
          color: Colors.red,
          text: "Why Parents Choose Us",
          boxColor: Color(0xffE6FCE8),
        ),

        SizedBox(height: 10),
        parentBox(
          iconData: Icons.emoji_events,
          text: "Course Completion Benefits",
          color: Colors.blue,
          boxColor: Color(0xffFBEFD4),
        ),
      ],
    );
  }

  Widget buildOverviewTabBar({
    required IconData iconData,
    required String textString,
    required Color color,
  }) {
    return Row(
      children: [
        SizedBox(width: 10),
        Icon(iconData, color: color, size: 25),
        SizedBox(width: 5),
        Text(
          textString,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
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

 