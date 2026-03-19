// ignore_for_file: file_names

import 'dart:async';
import 'package:apllication_6/detailsscreen.dart';
import 'package:apllication_6/notification.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

Widget bookItem(BuildContext context, String title, String img, String price) {
  return GestureDetector(
    onTap: () {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return Container(
            height: MediaQuery.of(context).size.height * 0.85,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: BookDetailScreen(title: title, image: img, price: price),
          );
        },
      );
    },
    child: Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 10),
          child: Image.asset(img, width: 120, height: 150, fit: BoxFit.cover),
        ),

        Padding(
          padding: EdgeInsets.only(top: 8),
          child: Text(title, style: TextStyle(fontSize: 14)),
        ),

        Padding(
          padding: EdgeInsets.only(top: 5),
          child: Text(
            price,
            style: TextStyle(
              color: Color(0xff54408C),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  );
}

class Datamodel {
  String image;
  String title;
  String offer;
  MaterialButton button;
  Datamodel({
    required this.image,
    required this.title,
    required this.offer,
    required this.button,
  });
}

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  PageController controller = PageController();
  int totalDots = 0;
  int selectedindex = 0;
  List<Datamodel> data = [
    Datamodel(
      image: "images/Image.png",
      title: "Special Offer",
      offer: "Discount 25%",
      button: MaterialButton(
        onPressed: () {},
        color: Color(0xff54408C),
        child: Text("Order Now", style: TextStyle(color: Colors.white)),
      ),
    ),
    Datamodel(
      image: "images/Image.png",
      title: "Special Offer",
      offer: "Discount 25%",
      button: MaterialButton(
        onPressed: () {},
        color: Color(0xff54408C),
        child: Text("Order Now", style: TextStyle(color: Colors.white)),
      ),
    ),
    Datamodel(
      image: "images/Image.png",
      title: "Special Offer",
      offer: "Discount 25%",
      button: MaterialButton(
        onPressed: () {},
        color: Color(0xff54408C),
        child: Text("Order Now", style: TextStyle(color: Colors.white)),
      ),
    ),
  ];
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(Duration(seconds: 4), (timer) {
      if (mounted) {
        setState(() {
          totalDots++;
          if (totalDots >= data.length) {
            totalDots = 0;
          }
        });

        controller.animateToPage(
          totalDots,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeIn,
        );
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Home",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.black,
            ),
          ),
        ),
        actions: [
          MaterialButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => notification()),
              );
            },
            child: Image.asset(
              "Icon/Bell-Outline@2x.png",
              height: 24,
              width: 24,
            ),
          ),
        ],
        leading: Padding(
          padding: const EdgeInsets.all(12),
          child: Image.asset("Icon/Search@2x.png", height: 24, width: 24),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: SizedBox(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 146,
                  child: PageView.builder(
                    controller: controller,
                    itemCount: data.length,
                    onPageChanged: (value) {
                      setState(() {
                        totalDots = value;
                      });
                    },
                    itemBuilder: (context, index) {
                      Datamodel item = data[index];

                      return Container(
                        margin: EdgeInsets.only(right: 10),
                        height: 146,
                        width: 327,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: 23),
                                  child: Text(
                                    item.title,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: EdgeInsets.only(left: 23),
                                  child: Text(item.offer),
                                ),

                                SizedBox(height: 10),

                                Padding(
                                  padding: EdgeInsets.only(left: 23),
                                  child: item.button,
                                ),
                              ],
                            ),

                            Padding(
                              padding: EdgeInsets.only(left: 40),
                              child: Image.asset(item.image, width: 150),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 10),

                DotsIndicator(
                  dotsCount: data.length,
                  position: totalDots.toDouble(),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Top of Week",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff121212),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      label: Text(
                        "See all",
                        style: TextStyle(
                          color: Color(0xff54408C),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: bookItem(
                              context,
                              "The Kite Runner",
                              "images/Mask Group.png",
                              "\$14",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Clean Code",
                              "images/mask.png",
                              "\$20",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Hollow Knight",
                              "images/Mask Group2.png",
                              "\$15",
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: bookItem(
                              context,
                              "Modern Art",
                              "images/mask.png",
                              "\$25",
                            ),
                          ),

                          SizedBox(width: 20),
                        ],
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Best Vendors",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff121212),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      label: Text(
                        "See all",
                        style: TextStyle(
                          color: Color(0xff54408C),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                      Image.asset(
                        "images/Frameeee.png",
                        width: 351,
                        height: 80,
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Authors",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff121212),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      label: Text(
                        "See all",
                        style: TextStyle(
                          color: Color(0xff54408C),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Image.asset(
                        "images/Auto Layout Horizontal.png",
                        width: 397,
                        height: 183,
                      ),
                      Image.asset(
                        "images/Auto Layout Horizontal.png",
                        width: 397,
                        height: 183,
                      ),
                      Image.asset(
                        "images/Auto Layout Horizontal.png",
                        width: 397,
                        height: 183,
                      ),
                      Image.asset(
                        "images/Auto Layout Horizontal.png",
                        width: 397,
                        height: 183,
                      ),
                      Image.asset(
                        "images/Auto Layout Horizontal.png",
                        width: 397,
                        height: 183,
                      ),
                      Image.asset(
                        "images/Auto Layout Horizontal.png",
                        width: 397,
                        height: 183,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
