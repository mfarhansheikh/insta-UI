import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:insta/screen/activity_screen.dart';
import 'package:insta/screen/add_post_screen.dart';
import 'package:insta/screen/home_screen.dart';
import 'package:insta/screen/profile_screen.dart';
import 'package:insta/screen/search_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});



  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {

int selectedIndex = 0;

  final List<Widget> pages = [
    HomeScreen(),
    SearchScreen(),
    AddPostScreen(),
    ActivityScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: pages[selectedIndex],


      bottomNavigationBar: BottomNavigationBar(currentIndex: selectedIndex,
      type: BottomNavigationBarType.fixed,
      onTap: (index){
        setState(() {
          selectedIndex =index;
        });
      },
      items: const [ 
        BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
        BottomNavigationBarItem(icon:Icon(Icons.search), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
      ],
      ),
    );
  }
}