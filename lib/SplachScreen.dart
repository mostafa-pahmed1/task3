import 'package:animate_do/animate_do.dart';
import 'package:apllication_6/OnBoarding.dart';
import 'package:flutter/material.dart';

class Splachscreen extends StatefulWidget {
  const Splachscreen({super.key});

  @override
  State<Splachscreen> createState() => _SplachscreenState();
}

class _SplachscreenState extends State<Splachscreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Onboarding()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff54408C),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeInLeft(child: Image.asset("images/Vector.png")),

            SizedBox(height: 20, width: 12.62),

            FadeInDown(child: Image.asset("images/Chapter.png")),
          ],
        ),
      ),
    );
  }
}
