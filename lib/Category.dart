import 'package:apllication_6/notification.dart';
import 'package:flutter/material.dart';

class Categoryss {
  String image;
  String title;
  String prise;
  Categoryss({required this.image, required this.title, required this.prise});
}

List<Widget> tabs = [
  Text("All"),
  Text("Novels"),
  Text("Self Love"),
  Text("Science"),
  Text("Romantic"),
];
List<Categoryss> category = [
  Categoryss(
    image: "images/Category1.png",
    title: "The Da vinci Code",
    prise: "\$19.99",
  ),
  Categoryss(
    image: "images/Category2.png",
    title: "Carrie Fisher",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category3.png",
    title: "The Good Sister",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category4.png",
    title: "The Waiting",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category5.png",
    title: "Where Are You",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category6.png",
    title: "Bright Young Women",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category1.png",
    title: "The Da vinci Code",
    prise: "\$19.99",
  ),
  Categoryss(
    image: "images/Category2.png",
    title: "Carrie Fisher",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category3.png",
    title: "The Good Sister",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category4.png",
    title: "The Waiting",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category5.png",
    title: "Where Are You",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category6.png",
    title: "Bright Young Women",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category1.png",
    title: "The Da vinci Code",
    prise: "\$19.99",
  ),
  Categoryss(
    image: "images/Category2.png",
    title: "Carrie Fisher",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category3.png",
    title: "The Good Sister",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category4.png",
    title: "The Waiting",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category5.png",
    title: "Where Are You",
    prise: "\$27.12",
  ),
  Categoryss(
    image: "images/Category6.png",
    title: "Bright Young Women",
    prise: "\$27.12",
  ),
];

class Category extends StatelessWidget {
  const Category({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              "Category",
              style: TextStyle(
                color: Color(0xff121212),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          bottom: TabBar(
            tabs: tabs,
            isScrollable: true,
            indicatorColor: Color(0xff54408C),
            indicatorWeight: 2,
            labelColor: Color(0xff121212),
            unselectedLabelColor: Color(0xffA6A6A6),
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            unselectedLabelStyle: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
            ),
            tabAlignment: TabAlignment.start,
            dividerHeight: 0,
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
        
        body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 1,
            crossAxisSpacing: 1,
            mainAxisExtent: 240,
          ),
          itemCount: category.length,
          itemBuilder: (BuildContext context, int index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 16, left: 24.0),
                  child: Image.asset(category[index].image),
                ),
                SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.only(left: 24.0),
                  child: Text(
                    category[index].title,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Color(0xff121212),
                    ),
                  ),
                ),
                SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(left: 24.0),
                  child: Text(
                    category[index].prise,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Color(0xff54408C),
                    ),
                  ),
                ),
                SizedBox(height: 10),
              ],
            );
          },
        ),
      ),
    );
  }
}
