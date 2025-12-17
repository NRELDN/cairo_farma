import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/screens/HPbotBar.dart';
import 'package:cairo_farma/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Followup extends StatelessWidget {
  const Followup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Center(
              child: Container(
                margin: EdgeInsets.only(top: 145),
                child: ImageContainer(
                  assetName: "assets/images/check.png",
                  height: 100,
                  width: 100,
                ),
              ),
            ),
            SizedBox(
              height: 88,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      "Congratulations! Your password has been \n changed. Click Continue to log in",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Poppins',
                          color: AppColor.greytxt)),
                ],
              ),
            ),
            SizedBox(
              height: 35,
            ),
            TextContainer(
              onTap: () {
                Get.to(() => HomePage());
              },
              height: 60,
              width: double.infinity,
              color: AppColor.azr2,
              txtColor: AppColor.abyd,
              fontSize: 14,
              text: "Follow-up",
              margin: EdgeInsets.symmetric(horizontal: 20),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
