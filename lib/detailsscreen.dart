import 'package:flutter/material.dart';

class BookDetailScreen extends StatelessWidget {
  String title;
  String image;
  String price;

  BookDetailScreen({
    required this.title,
    required this.image,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: Padding(
          padding: EdgeInsets.only(left: 10),
          child: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),

        actions: [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: IconButton(
              icon: Icon(Icons.more_horiz, color: Colors.black),
              onPressed: () {},
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            Padding(
              padding: EdgeInsets.only(top: 20),
              child: Center(
                child: Container(
                  height: 350,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        spreadRadius: 5,
                      )
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(image, fit: BoxFit.cover),
                  ),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 20, left: 24, right: 24),
              child: Row(
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Icon(Icons.favorite, color: Colors.indigo),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 10, left: 24),
              child: Row(
                children: [
                  Image.asset(
                    "images/gooday_logo.png",
                    height: 30,
                    errorBuilder: (c, e, s) {
                      return Text(
                        "GooDay",
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 15, left: 24, right: 24),
              child: Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 20, left: 24),
              child: Row(
                children: [
                  Text(
                    "Review",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 8, left: 24),
              child: Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  Icon(Icons.star_half, color: Colors.amber, size: 20),
                  SizedBox(width: 8),
                  Text("(4.0)", style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 30, left: 24, right: 24),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.remove, size: 20),
                        Padding(
                          padding: EdgeInsets.only(left: 10, right: 10),
                          child: Text("1"),
                        ),
                        Icon(Icons.add, size: 20),
                      ],
                    ),
                  ),

                  Spacer(),

                  Text(
                    price,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 25, left: 24, right: 24),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xff54408C),
                      ),
                      child: Text("Continue shopping"),
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "View cart",
                        style: TextStyle(color: Color(0xff54408C)),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}