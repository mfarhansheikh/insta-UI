import 'package:flutter/material.dart';
import 'package:insta/screen/main_screen.dart';

void main(){
runApp(Insta());
}

class Insta extends StatelessWidget {
  const Insta({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),

    );
  }
}

