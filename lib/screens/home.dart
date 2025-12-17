import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/screens/product.dart';
import 'package:cairo_farma/screens/welcome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedCat = 0;

  var coffeeList = [
    {
      "image": "assets/images/image1.png",
      "title": "Accu-check Active \n Test Strip",
      "price": 150,
    },
    {
      "image": "assets/images/image1.png",
      "title": "Accu-check Active \n Test Strip",
      "price": 150,
    },
    {
      "image": "assets/images/image1.png",
      "title": "Accu-check Active \n Test Strip",
      "price": 150,
    },
    {
      "image": "assets/images/image1.png",
      "title": "Accu-check Active \n Test Strip",
      "price": 150,
    },
  ];

  final PageController _pageController = PageController();
  final List<Map<String, String>> sliderData = [
    {
      "title": "Save extra on \n every order",
      "subtitle": "Etiam mollis metus \n non faucibus . ",
      "image": "assets/images/Mask.png"
    },
    {
      "title": "Exclusive Deals \n Just for You",
      "subtitle": "Get the best offers \n on top products.",
      "image": "assets/images/Mask.png"
    },
    {
      "title": "Limited Time Offers \n Don't Miss Out!",
      "subtitle": "Grab discounts before \n they are gone!",
      "image": "assets/images/Mask.png"
    }
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [AppColor.azr2Appbar1, AppColor.azr2Appbar2]),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(15),
                      bottomRight: Radius.circular(15),
                    )),
                child: Row(
                  children: [
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/images/Ellipse18.png"),
                              fit: BoxFit.fill)),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),
            Expanded(
              flex: 7,
              child: Container(
                color: const Color(0xFFF9F9F9),
              ),
            )
          ],
        ),
        ListView(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Container(
              height: 40,
              width: 40,
              margin: const EdgeInsets.only(top: 20, left: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.white,
                image: const DecorationImage(
                    image: AssetImage("assets/images/Ellipse18.png"),
                    fit: BoxFit.fill),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 20, left: 30, right: 12),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.notifications_none_rounded,
                      color: Colors.white,
                      size: 25,
                    ),
                    SizedBox(
                      width: 13,
                    ),
                    InkWell(
                      onTap: () {
                        Get.offAll(() => Welcome());
                      },
                      child: ImageContainer(
                        assetName: "assets/images/login1.png",
                        height: 25,
                        width: 25,
                      ),
                    ),
                  ]),
            ),
          ]),
          const SizedBox(
            height: 25,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 30),
            child: Text("Hi, Rahul",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Overpass',
                    color: AppColor.abyd)),
          ),
          const SizedBox(
            height: 5,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 30),
            child: Text("Welcome to Nilkanth Medical Store",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Overpass',
                    color: AppColor.abyd)),
          ),
          const SizedBox(
            height: 40,
          ),
          Container(
              padding: const EdgeInsets.only(right: 0, left: 10),
              margin: const EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: AppColor.abyd,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 1,
                      blurRadius: 14,
                      offset: const Offset(0, 3), // changes position of shadow
                    ),
                  ]),
              child: TextFormField(
                  decoration: InputDecoration(
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Color(0xFF52555A),
                  size: 25,
                ),
                hintText: "Search Medicine & Healthcare products",
                hintStyle:
                    const TextStyle(color: Color(0xFF52555A), fontSize: 16),
              ))),
          const SizedBox(
            height: 21,
          ),
          Column(
            children: [
              SizedBox(
                height: 160,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: sliderData.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 30),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage(sliderData[index]["image"]!),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: EdgeInsets.only(left: 24, top: 30),
                                child: Text(
                                  sliderData[index]["title"]!,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: 'Overpass',
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                              SizedBox(height: 12),
                              Container(
                                margin: EdgeInsets.only(left: 24),
                                child: Text(
                                  sliderData[index]["subtitle"]!,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Overpass',
                                    color: Color.fromARGB(139, 15, 70, 166),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: InkWell(
                              onTap: () {
                                Get.to(() => Product());
                              },
                              child: Container(
                                alignment: Alignment.center,
                                height: 25,
                                width: 120,
                                decoration: BoxDecoration(
                                  color: AppColor.azr2Shop,
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(25),
                                    topRight: Radius.circular(25),
                                  ),
                                ),
                                child: Text(
                                  "Shop",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Overpass',
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 10),
              SmoothPageIndicator(
                controller: _pageController,
                count: sliderData.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: Colors.blue,
                  dotHeight: 8,
                  dotWidth: 8,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 30,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Deals of the Day",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Overpass',
                      color: AppColor.ko7ly),
                ),
                Text(
                  "More",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Overpass',
                      color: Colors.blue),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          Container(
              height: 500,
              margin: const EdgeInsets.symmetric(horizontal: 30),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 15,
                ),
                itemCount: coffeeList.length,
                itemBuilder: (context, index) => HomeCard(
                  onTap: () {},
                  assetName: "${coffeeList[index]["image"]}",
                  txtTitle: "${coffeeList[index]["title"]}",
                  txtPrice: " ${coffeeList[index]["price"]}",
                  starColor: AppColor.asfr,
                ),
              ))
        ]),
        Positioned(
          bottom: 87,
          right: 0,
          left: 0,
          child: InkWell(
            onTap: () {
              Get.to(() => Product());
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 140),
              alignment: Alignment.center,
              height: 25,
              width: 120,
              decoration: BoxDecoration(
                color: AppColor.azr2Shop,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: Text(
                "Shop",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Overpass',
                  color: Colors.white,
                ),
              ),
            ),
          ),
        )
      ],
    ));
  }
}
