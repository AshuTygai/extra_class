
import 'package:flutter/material.dart';

class QaScrren extends StatefulWidget {
  const QaScrren({super.key});

  @override
  State<QaScrren> createState() => _QaScrrenState();
}

class _QaScrrenState extends State<QaScrren> {
  String dropDownSubjectValue = "English";
  String dropDownLectureValue = "Lecture 1";

  @override
  Widget build(BuildContext context) {
    return   SingleChildScrollView(
        child: Column(
          //  video example section
          children: [

            SizedBox(height: 20),
            Commonsection(
              backgroundContainerColor: Color(0xffecfdf5),
              circleAvatarColor: Colors.green,
              title: "कैसे करें इस्तेमाल?",
              subTittle: "Video tutorial देखें",
              iconData: Icons.play_arrow,
              tralingWidget: Icon(Icons.arrow_forward_outlined),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Divider(color: Colors.grey.shade300, thickness: 2),
            ),
            SizedBox(height: 20),
            // Ai chat section bannya h okay h
            Commonsection(
              circleAvatarColor: Color(0xffa855f7),
              backgroundContainerColor: Color(0xfffaf5ff),
              title: "AI के साथ Chat करें",
              subTittle: "तुरंत जवाब पाएं",
              iconData: Icons.chat_bubble_outline,
              tralingWidget: SizedBox(
                width: 100,
                height: 50,

                child: Row(
                  children: [
                    Icon(Icons.star_border, color: Color(0xffeab308)),
                    SizedBox(width: 2),
                    Text(
                      "Popular",
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),

            // normal Q&A
            Container(
              height: 400,
              width: double.infinity,
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xfffff7ed),
                boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 1)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  ListTile(
                    leading: CircleAvatar(
                      radius: 40,
                      backgroundColor: Color(0xfff97316),
                      child: Center(
                        child: Icon(
                          Icons.menu_book,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                    title: Text(
                      "Subject के अनुसार Q&A",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text("Class और Subject चुनें"),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "      Subject चुनें:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ), // 6 times h
                  SizedBox(height: 10),
                  Container(
                    width: double.maxFinite,
                    color: Colors.white,
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    child: DropdownButton<String>(
                      items: [
                        DropdownMenuItem(value: "Math", child: Text("Math")),
                        DropdownMenuItem(
                          value: "English",
                          child: Text("English"),
                        ),
                        DropdownMenuItem(
                          value: "Computer",
                          child: Text("Computer"),
                        ),
                        DropdownMenuItem(
                          value: "Skills",
                          child: Text("Skills"),
                        ),
                      ],
                      onChanged: (String? value) {
                        setState(() {
                          dropDownSubjectValue = value!;
                        });
                      },
                      value: dropDownSubjectValue,
                      underline: SizedBox(),
                      padding: EdgeInsets.only(left: 20),
                      icon: Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [Icon(Icons.arrow_drop_down)],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "      Lecture चुनें:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ), // 6 times h
                  SizedBox(height: 10),
                  Container(
                    width: double.maxFinite,
                    color: Colors.white,
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    child: DropdownButton<String>(
                      items: [
                        DropdownMenuItem(
                          value: "Lecture 1",
                          child: Text("Lecture 1"),
                        ),
                        DropdownMenuItem(
                          value: "Lecture 2",
                          child: Text("Lecture 2"),
                        ),
                        DropdownMenuItem(
                          value: "Lecture 3",
                          child: Text("Lecture 3"),
                        ),
                        DropdownMenuItem(
                          value: "Lecture 4",
                          child: Text("Lecture 4"),
                        ),
                      ],
                      onChanged: (String? value) {
                        setState(() {
                          dropDownLectureValue = value!;
                        });
                      },
                      value: dropDownLectureValue,
                      underline: SizedBox(),
                      padding: EdgeInsets.only(left: 20),
                      icon: Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [Icon(Icons.arrow_drop_down)],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xfff97316),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                        shadowColor: Colors.grey,
                        fixedSize: Size(350, 50),
                      ),
                      child: Text(
                        " Q&A देखें",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            //  weekly common doubts box
            Commonsection(
              title: "Weekly Common Doubts",
              subTittle: "सप्ताह के मुख्य सवाल",
              iconData: Icons.video_call_outlined,
              tralingWidget: Container(
                height:  35,
                width: 75,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "New",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              backgroundContainerColor: Color(0xffecfeff),
              circleAvatarColor: Color(0xff3b82f6),
            ),
            // next custom doubts
            SizedBox(height: 10),
            Container(
              height: 380,
              width: double.infinity,
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xfff0fdf4),
                boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 1)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  ListTile(
                    leading: CircleAvatar(
                      radius: 40,
                      backgroundColor: Color(0xff14b8a6),
                      child: Center(
                        child: Icon(
                          Icons.mode_edit,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                    title: Text(
                      "अपना Doubt लिखें",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text("हमारे experts आपको जवाब देंगे"),
                  ),

                  SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: TextField(
                      maxLines: 6,
                      maxLength: 1200,

                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border:  OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ) ,


                        hintText: " यहाँ अपना सवाल लिखें..." ,



                      ),
                    ),
                  ),

                  Row(
                    children: [
                      SizedBox(

                        width: 200,
                        height: 60,
                        child: Row(
                          children: [
                            SizedBox(width: 10,),
                            Icon(Icons.help_outline),
                            SizedBox(width: 5,),
                            Text("24 घंटे में जवाब मिलेगा" , style: TextStyle(fontSize: 16 , fontWeight: FontWeight.bold),),
                          ],
                        ),
                      ),
                      // ab hum krte h use aage ek button baana h okay h baat yhe perfect

                      SizedBox(width: 30,),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor:  Color(0xff14b8a6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 5,
                          shadowColor: Colors.grey,
                          fixedSize: Size(170, 50),
                        ),
                        child: Text(
                          " Submit",
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text("10,000+" , style: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold),),
                    Text("Doubts Solved", style: TextStyle(fontSize: 15 ),),
                  ],
                ),
                Column(
                  children: [
                    Text("24/7" , style: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold),),
                    Text("Available", style: TextStyle(fontSize: 15 ),),
                  ],
                ),
                Column(
                  children: [
                    Text("5 min" , style: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold),),
                    Text("Avg Response", style: TextStyle(fontSize: 15 ),),
                  ],
                ),



              ],
            ),
            SizedBox(height: 130,),
          ],
        ),

    );
  }

  Widget Commonsection({
    required String title,
    required String subTittle,
    required IconData iconData,
    required Widget tralingWidget,
    required Color backgroundContainerColor,
    required Color circleAvatarColor,
  }) {
    return Container(
      height: 100,
      width: double.infinity,
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: backgroundContainerColor,
        boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 1)],
      ),
      child: Center(
        child: ListTile(
          leading: CircleAvatar(
            radius: 40,
            backgroundColor: circleAvatarColor,
            child: Center(child: Icon(iconData, color: Colors.white, size: 30)),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 20,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(subTittle),
          trailing: tralingWidget,
        ),
      ),

    );
  }
}


