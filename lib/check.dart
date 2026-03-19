import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Splachscreen.dart';
import 'sign_in.dart';

class Check extends StatefulWidget {
  const Check({super.key});

  @override
  State<Check> createState() => _CheckState();
}

class _CheckState extends State<Check> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkFirstTime();
    });
  }

  Future<void> checkFirstTime() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    bool? firstTime = prefs.getBool('first_time');

    if (firstTime == null) {

      await prefs.setBool('first_time', false);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Splachscreen()),
      );

    } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Signin()),
      );

    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}