
import 'package:flutter/material.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool valueChange = false;
  bool valueChangeNotification = false;
  @override
  Widget build(BuildContext context) {
    return   SingleChildScrollView(
        child: Column(
          children: [

            commonSettingWidget(
              containerHeight: 270,

              widget: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Text(
                    "     Account Settings",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 3),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.grey.shade200),
                  ),
                  SizedBox(height: 3),
                  commonListTile(
                    iconColor: Colors.black,
                    leadingColor: Color(0xffE7F2FD),
                    tittle: "Edit Profile",
                    subTitle: "Name, photo and information",
                    iconsData: Icons.person,
                    trailingWidget: Icon(Icons.arrow_circle_right_outlined),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.grey.shade200),
                  ),
                  SizedBox(height: 3),
                  commonListTile(
                    iconColor: Color(0xffFAA24E),
                    leadingColor: Color(0xffFFF3E0),
                    tittle: "Change Password",
                    subTitle: "For security",
                    iconsData: Icons.lock,
                    trailingWidget: Icon(Icons.arrow_circle_right_outlined),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            commonSettingWidget(
              containerHeight: 370,
              widget: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Text(
                    "     App Preferences",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 3),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.grey.shade200),
                  ),
                  SizedBox(height: 3),
                  commonListTile(
                    iconColor: Colors.blue,
                    leadingColor: Color(0xffE8F5E8),
                    tittle: "Language",
                    subTitle: "English",
                    iconsData: Icons.public_rounded,
                    trailingWidget: Icon(Icons.arrow_circle_right_outlined),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.grey.shade200),
                  ),
                  SizedBox(height: 3),
                  commonListTile(
                    iconColor: Color(0xffFAA24E),
                    leadingColor: Color(0xfffFF8E1),
                    tittle: "Dark Mode",
                    subTitle: "For night time",
                    iconsData: Icons.dark_mode,
                    trailingWidget: Switch(
                      value: valueChange,
                      onChanged: (value) {
                        setState(() {
                          valueChange = value;
                        });
                      },
                      activeColor: Colors.white,
                      activeTrackColor: Colors.green,
                      inactiveThumbColor: Colors.black,
                      inactiveTrackColor: Colors.grey.shade200,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.grey.shade200),
                  ),
                  SizedBox(height: 3),
                  commonListTile(
                    iconColor: Colors.green,
                    leadingColor: Color(0xffE7F4FD),
                    tittle: "Notifications",

                    subTitle: "Study reminders",
                    iconsData: Icons.notifications,
                    trailingWidget: Switch(
                      value: valueChangeNotification,
                      onChanged: (value) {
                        setState(() {
                          valueChangeNotification = value;
                        });
                      },
                      activeColor: Colors.white,
                      activeTrackColor: Colors.green,
                      inactiveThumbColor: Colors.black,
                      inactiveTrackColor: Colors.grey.shade200,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),
            commonSettingWidget(
              containerHeight: 370,
              widget: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Text(
                    "     Help & Support",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 3),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.grey.shade200),
                  ),
                  SizedBox(height: 3),
                  commonListTile(
                    iconColor: Colors.red,
                    leadingColor: Color(0xffE8F5E8),
                    tittle: " FAQ",
                    subTitle: "Frequently asked questions",
                    iconsData: Icons.help,
                    trailingWidget: Icon(Icons.arrow_circle_right_outlined),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.grey.shade200),
                  ),
                  SizedBox(height: 3),
                  commonListTile(
                    iconColor: Colors.grey,
                    leadingColor:  Color(0xffE7F2FD),
                    tittle: "Contact Us",
                    subTitle: "Talk to support team",
                    iconsData: Icons.support_agent,
                    trailingWidget: Icon(Icons.arrow_circle_right_outlined),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.grey.shade200),
                  ),
                  SizedBox(height: 3),
                  commonListTile(
                    iconColor: Colors.blue,
                    leadingColor: Color(0xffFFF3E0),
                    tittle: "User Guide",

                    subTitle: "How to use the app",
                    iconsData: Icons.menu_book,
                    trailingWidget: Icon(Icons.arrow_circle_right_outlined),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            commonSettingWidget(
              containerHeight: 140,
              widget: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Text(
                    "     About",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 3),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.grey.shade200),
                  ),
                  SizedBox(height: 3),
                  commonListTile(
                    iconColor: Color(0xffFAA24E),
                    leadingColor: Color(0xffE7F2FD),
                    tittle: " Share App",
                    subTitle: "Tell your friends",
                    iconsData: Icons.share,
                    trailingWidget: Icon(Icons.arrow_circle_right_outlined),
                  ),

                ],
              ),
            ),
            SizedBox(height: 150),
          ],
        ),

    );
  }

  Widget commonSettingWidget({
    required double containerHeight,

    required Widget widget,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Card(
        elevation: 6,
        child: Container(
          height: containerHeight,

          width: double.infinity,

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: widget,
        ),
      ),
    );
  }

  Widget commonListTile({
    required String tittle,
    required Color leadingColor,
    required String subTitle,
    required IconData iconsData,
    required Color iconColor ,
    required Widget trailingWidget,
  }) {
    return ListTile(
      leading: Container(
        height: 55,
        width: 55,

        decoration: BoxDecoration(
          color: leadingColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(iconsData , color: iconColor,),
      ),
      title: Text(tittle, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subTitle),

      trailing: trailingWidget,
    );
  }
}


