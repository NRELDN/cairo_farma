// ignore_for_file: file_names, unused_local_variable
import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/screens/favorite.dart';
import 'package:cairo_farma/screens/home.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  String? userId;
  // HomeController homeController = Get.put(HomeController());
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const Home(),
      const Home(),
      Favorite(),
      const Home(),
    ];

    return SafeArea(
      top: false,
      child: WillPopScope(
        onWillPop: () async {
          if (_currentIndex == 0) {
            return true; // السماح بالرجوع إذا كانت الشاشة الحالية هي الصفحة الرئيسية
          } else {
            setState(() {
              _currentIndex =
                  0; // العودة إلى الصفحة الرئيسية إذا كانت الشاشة الحالية ليست الصفحة الرئيسية
            });
            return false; // منع الرجوع الافتراضي
          }
        },
        child: Scaffold(
            extendBody: true,
            bottomNavigationBar: Container(
              // padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                    topRight: Radius.circular(15),
                    topLeft: Radius.circular(15)),
                color: AppColor.abyd,
              ),
              height: 87,
              child: BottomNavigationBar(
                showUnselectedLabels: false,
                showSelectedLabels: false,
                unselectedLabelStyle: const TextStyle(fontFamily: 'cairo'),
                backgroundColor: Colors.transparent,
                elevation: 0,
                selectedItemColor: AppColor.eswd,
                unselectedItemColor: AppColor.greytxt,
                currentIndex: _currentIndex,
                type: BottomNavigationBarType.fixed,
                selectedLabelStyle: const TextStyle(fontFamily: 'cairo'),
                onTap: (int index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                items: [
                  BottomNavigationBarItem(
                    icon: _currentIndex == 0
                        ? Column(
                            children: [
                              const Icon(Icons.home_filled,
                                  color: AppColor.eswd, size: 25),
                              const SizedBox(height: 3),
                              Container(
                                height: 8,
                                width: 8,
                                decoration: BoxDecoration(
                                  color: AppColor.azr2,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          )
                        : const Icon(Icons.home_rounded,
                            color: AppColor.greytxt, size: 25),
                    label: '',
                  ),
                  BottomNavigationBarItem(
                    icon: _currentIndex == 1
                        ? Column(
                            children: [
                              const Icon(
                                Icons.shopping_cart,
                                color: AppColor.eswd,
                                size: 25,
                              ),
                              const SizedBox(height: 3),
                              Container(
                                height: 8,
                                width: 8,
                                decoration: BoxDecoration(
                                  color: AppColor.azr2,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          )
                        : const Icon(Icons.shopping_cart_outlined,
                            color: AppColor.greytxt, size: 25),
                    label: '',
                  ),
                  BottomNavigationBarItem(
                    icon: _currentIndex == 2
                        ? Column(
                            children: [
                              const Icon(
                                Icons.favorite,
                                color: AppColor.eswd,
                                size: 25,
                              ),
                              const SizedBox(height: 3),
                              Container(
                                height: 8,
                                width: 8,
                                decoration: BoxDecoration(
                                  color: AppColor.azr2,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          )
                        : const Icon(Icons.favorite_border,
                            color: AppColor.greytxt, size: 25),
                    label: '',
                  ),
                  BottomNavigationBarItem(
                    icon: _currentIndex == 3
                        ? Column(
                            children: [
                              const Icon(
                                Icons.person_3,
                                color: AppColor.eswd,
                                size: 25,
                              ),
                              const SizedBox(height: 3),
                              Container(
                                height: 8,
                                width: 8,
                                decoration: BoxDecoration(
                                  color: AppColor.azr2,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          )
                        : const Icon(Icons.person_3_outlined,
                            color: AppColor.greytxt, size: 25),
                    label: '',
                  ),
                ],
              ),
            ),
            body: screens[_currentIndex]),
      ),
    );
  }
}
