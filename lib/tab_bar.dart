import 'package:extra_class/color_class.dart';
import 'package:extra_class/second_tab_bar.dart';
import 'package:extra_class/tab_view.dart';
import 'package:flutter/material.dart';

class CustomTabBar extends StatefulWidget {
  const CustomTabBar({super.key});

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    TabController tabController = TabController(length: 2, vsync: this);
    return   Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 230,
              child: TabBar(
                controller: tabController,
                labelColor: Colors.green,
                isScrollable: false,
                unselectedLabelColor: Colors.black,
                indicatorColor: Colors.green,
                dividerColor: Colors.transparent,
                padding: EdgeInsets.zero,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
                unselectedLabelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
                labelPadding: EdgeInsets.only(left: 0, right: 0),
                indicatorSize: TabBarIndicatorSize.label,

                tabs: [
                  Tab(text: ("Overview")),
                  Tab(text: ("3 Year Plan")),
                ],
              ),
            ),
          ),


              SizedBox(
                height: 600,
               child: TabBarView(
                controller: tabController,
                children: [TabView(), SecondTabBar()],
                           ),
             ),

        ],
      );

  }
}

