import 'package:apllication_6/notification.dart';
import 'package:flutter/material.dart';

class details {
  String image;
  String title;
  String price;
  int count = 0;
  details({
    required this.image,
    required this.title,
    required this.price,
    this.count = 0,
  });
}

List<details> data = [
  details(
    image: "images/Category6.png",
    title: "Regular Fit Slogan",
    price: "\$ 20.99",
  ),
  details(
    image: "images/Category5.png",
    title: "where are you",
    price: "\$ 27.12",
  ),
];

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Cart",
          style: TextStyle(
            color: Color(0xff121212),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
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
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.builder(
            shrinkWrap: true,
            itemCount: data.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.only(top: 20.0, left: 17.0),
                child: Container(
                  height: 107,
                  width: 342,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffE6E6E6), width: 2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              data[index].image,
                              height: 80,
                              width: 80,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 16.0,
                              top: 14.0,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data[index].title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Color(0xff121212),
                                  ),
                                ),
                                SizedBox(height: 36.63),
                                Text(
                                  data[index].price,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Color(0xff121212),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: MaterialButton(
                          onPressed: () {
                            setState(() {
                              data[index].count = 0;
                            });
                          },
                          child: Icon(
                            Icons.delete_outline,
                            color: Color(0xffED1010),
                            size: 20,
                          ),
                        ),
                      ),

                      Positioned(
                        top: 60,
                        right: 0,
                        child: MaterialButton(
                          onPressed: () {
                            setState(() {
                              data[index].count++;
                            });
                          },
                          child: Icon(Icons.add_circle_outline_rounded),
                        ),
                      ),
                      Positioned(
                        top: 69.99,
                        left: 280,

                        child: Text(
                          "${data[index].count}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xff121212),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 60,
                        left: 200,
                        child: MaterialButton(
                          onPressed: () {
                            if (data[index].count > 0)
                              setState(() {
                                data[index].count--;
                              });
                            else
                              data[index].count = 0;
                          },
                          child: Icon(Icons.remove_circle_outline_rounded),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(top: 42.0, left: 17.0),
            child: Container(
              child: Row(
                children: [
                  Text(
                    "Sub-total",
                    style: TextStyle(
                      color: Color(0xff808080),
                      fontWeight: FontWeight.w400,
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(width: 185),
                  if (data[0].count > 0 || data[1].count > 0)
                    Text(
                      "\$ ${(data[0].count * 20.99) + (data[1].count * 27.12)}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Color(0xff121212),
                      ),
                    ),
                  if (data[0].count == 0 && data[1].count == 0)
                    Text(
                      "\$ 0.00",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Color(0xff121212),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Container(
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 11.0, left: 17.0),
                  child: Text(
                    "VAT (%)",
                    style: TextStyle(
                      color: Color(0xff808080),
                      fontWeight: FontWeight.w400,
                      fontSize: 20,
                    ),
                  ),
                ),
                SizedBox(width: 200),
                Text(
                  "\$ 0.00",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    color: Color(0xff121212),
                  ),
                ),
              ],
            ),
          ),
          Container(
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 11.0, left: 17.0),
                  child: Text(
                    "Shipping fee",
                    style: TextStyle(
                      color: Color(0xff808080),
                      fontWeight: FontWeight.w400,
                      fontSize: 20,
                    ),
                  ),
                ),
                SizedBox(width: 160),
                Text(
                  "\$ 30",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    color: Color(0xff121212),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 16, color: Color(0xffE5E5E5)),
          Container(
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 11.0, left: 17.0),
                  child: Text(
                    "Total",
                    style: TextStyle(
                      color: Color(0xff808080),
                      fontWeight: FontWeight.w400,
                      fontSize: 20,
                    ),
                  ),
                ),
                SizedBox(width: 225),
                Text(
                  "\$ ${((data[0].count * 20.99) + (data[1].count * 27.12)) + 30.00}",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    color: Color(0xff121212),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 32.0, left: 21.0),
            child: SizedBox(
              width: 341, 
              height: 54,
              child: MaterialButton(
                onPressed: () {},
                color: Color(0xff121212),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center, 
                  children: [
                    Text(
                      "Go To Checkout",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: 8), 
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
