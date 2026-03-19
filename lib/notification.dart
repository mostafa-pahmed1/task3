import 'package:flutter/material.dart';

class Datamodel {
  String image;
  String title;
  String state;
  String items;
  Datamodel({
    required this.image,
    required this.title,
    required this.state,
    required this.items,
  });
}

final List<Datamodel> data = [
  Datamodel(
    image: "images/Notification1.png",
    title: "Carrie Fisher",
    state: "On the way",
    items: "1 items",
  ),
  Datamodel(
    image: "images/Notification2.png",
    title: "The Da vinci Code",
    state: "Delivered",
    items: "1 items",
  ),
  Datamodel(
    image: "images/Notification3.png",
    title: "Carrie Fisher",
    state: "Delivered",
    items: "5 items",
  ),
  Datamodel(
    image: "images/Notification4.png",
    title: "The Waiting",
    state: "Cancelled",
    items: "2 items",
  ),
];

class notification extends StatelessWidget {
  const notification({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notification"), centerTitle: true),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (index == 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 42, left: 24),
                        child: Text(
                          "Current",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Color(0xff121212),
                          ),
                        ),
                      ),

                    if (index == 1)
                      Padding(
                        padding: const EdgeInsets.only(left: 24, top: 20),
                        child: Text(
                          "October 2021",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),

                    Container(
                      margin: EdgeInsets.only(left: 24, right: 24, top: 16),
                      height: 80,
                      width: 327,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Color(0xffE8E8E8), width: 2),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Image.asset(
                              data[index].image,
                              height: 48,
                              width: 48,
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                data[index].title,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: Color(0xff121212),
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  if (data[index].state == "Delivered")
                                    Text(
                                      data[index].state,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: Color(0xff18A057),
                                      ),
                                    ),
                                  if (data[index].state == "On the way")
                                    Text(
                                      data[index].state,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: Color(0xff3784FB),
                                      ),
                                    ),
                                  if (data[index].state == "Cancelled")
                                    Text(
                                      data[index].state,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: Color(0xffEF5A56),
                                      ),
                                    ),

                                  SizedBox(width: 20),
                                  Text(
                                    data[index].items,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                      color: Color(0xff7A7A7A),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
