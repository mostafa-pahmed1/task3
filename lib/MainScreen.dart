import 'package:flutter/material.dart';
import 'package:apllication_6/HomeScreen.dart';
import 'package:apllication_6/Category.dart';
import 'package:apllication_6/cart.dart';
import 'package:apllication_6/profile.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedindex = 0;

  List<Widget> pages = [
    Homescreen(),  
    Category(),
    Cart(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  body: IndexedStack(
    index: selectedindex,
    children: pages,
  ),
  bottomNavigationBar: BottomNavigationBar(
    currentIndex: selectedindex,
    selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 15,
        unselectedFontSize: 15,
    onTap: (index) {
      setState(() {
        selectedindex = index;
      });
    },
    items: [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
      BottomNavigationBarItem(icon: Icon(Icons.document_scanner_sharp), label: "Category"),
      BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_rounded), label: "Cart"),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
    ],
  ),
);
  }
}