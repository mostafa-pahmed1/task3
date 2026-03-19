import 'package:apllication_6/sign_in.dart';
import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profile",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 40.0, left: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              child: Row(
                children: [
                  Image.asset("images/profile.png"),

                  Column(
                    children: [
                      Text(
                        "John Doe",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: Text(
                          "(+1) 234 567 890",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 100.0),
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => Signin()),
                        );
                      },
                      child: Text(
                        "Logout",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xffEF5A56),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.only(top: 60.0),
                child: Row(
                  children: [
                    Image.asset("Icon/Profile@2x.png", height: 30, width: 30),
                    SizedBox(width: 20),
                    Text(
                      "My Account",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xff121212),
                      ),
                    ),
                    SizedBox(width: 200),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Color(0xffA6A6A6),
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.only(top: 40.0),
                child: Row(
                  children: [
                    Image.asset("Icon/Location@2x.png", height: 30, width: 30),
                    SizedBox(width: 20),
                    Text(
                      "Address",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xff121212),
                      ),
                    ),
                    SizedBox(width: 225),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Color(0xffA6A6A6),
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.only(top: 40.0),
                child: Row(
                  children: [
                    Image.asset("Icon/Fire@2x.png", height: 30, width: 30),
                    SizedBox(width: 20),
                    Text(
                      "Offers & Promos",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xff121212),
                      ),
                    ),
                    SizedBox(width: 165),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Color(0xffA6A6A6),
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.only(top: 40.0),
                child: Row(
                  children: [
                    Image.asset("Icon/Heart@2x.png", height: 30, width: 30),
                    SizedBox(width: 20),
                    Text(
                      "Your Favorites",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xff121212),
                      ),
                    ),
                    SizedBox(width: 182),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Color(0xffA6A6A6),
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.only(top: 40.0),
                child: Row(
                  children: [
                    Image.asset("Icon/Document.png", height: 30, width: 30),
                    SizedBox(width: 20),
                    Text(
                      "Order History",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xff121212),
                      ),
                    ),
                    SizedBox(width: 190),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Color(0xffA6A6A6),
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.only(top: 40.0),
                child: Row(
                  children: [
                    Image.asset("Icon/Chat@2x.png", height: 30, width: 30),
                    SizedBox(width: 20),
                    Text(
                      "Help Center",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xff121212),
                      ),
                    ),
                    SizedBox(width: 202),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Color(0xffA6A6A6),
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
