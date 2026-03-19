import 'package:apllication_6/sign_in.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class Datamodel {
  String image;
  String title;
  String discription;
  Datamodel({
    required this.image,
    required this.title,
    required this.discription,
  });
}

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  PageController controller = PageController();
  int totalDots = 0;
  @override
  Widget build(BuildContext context) {
    List<Datamodel> data = [
      Datamodel(
        image: "images/Frame.png",
        title: "Now reading books will be easier",
        discription:
            " Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.",
      ),
      Datamodel(
        image: "images/Frame2.png",
        title: "Your Bookish Soulmate Awaits",
        discription:
            "Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience.",
      ),
      Datamodel(
        image: "images/Frame3.png",
        title: "Start Your Adventure",
        discription:
            " Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let's go!",
      ),
    ];
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 50.0, right: 291),
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Signin()),
                );
              },
              child: Text(
                "Skip",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff54408C),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 300,
            child: PageView.builder(
              controller: controller,
              onPageChanged: (value) {
                setState(() {
                  totalDots = value;
                });
              },
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                return Image.asset(item.image);
              },
            ),
          ),
          DotsIndicator(
            dotsCount: data.length,
            position: totalDots.toDouble(),
            decorator: DotsDecorator(
              size: const Size.square(9.0),
              activeSize: const Size(18.0, 9.0),
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.0),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: Text(
              data[totalDots].title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
          ),
          SizedBox(
            height: 45,
            child: Text(
              data[totalDots].discription,
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 120.0),
            child: MaterialButton(
              onPressed: () {
                if (totalDots < data.length - 1) {
                  controller.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                  );
                } else {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Signin()),
                  );
                }
              },
              color: Color(0xff54408C),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              height: 56,
              minWidth: 327,
              child: Text(
                totalDots == data.length - 1 ? "Get Started" : "Next",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
