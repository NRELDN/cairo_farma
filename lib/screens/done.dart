import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/screens/HPbotBar.dart';
import 'package:cairo_farma/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Done extends StatelessWidget {
  const Done({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        // width: double.infinity,
        child: Container(
          height: double.infinity,
          width: double.infinity,
          margin: EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/images/Ellipse1.png"),
                fit: BoxFit.fill),
          ),
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 25),
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/Ellipse2.png"),
                  fit: BoxFit.fill),
            ),
            child: Container(
              child: Column(
                children: [
                  ImageContainer(
                    assetName: "assets/images/ok.png",
                    height: 380,
                    width: 380,
                    margin: EdgeInsets.only(top: 85),
                  ),
                  SizedBox(height: 5),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 60),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                            "Your details have been sent to \n the company and you will be \n contacted by a representative of \n the company",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins',
                                color: AppColor.eswd)),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),
                  TextContainer(
                    onTap: () {
                      Get.to(() => HomePage());
                    },
                    height: 60,
                    width: 275,
                    color: AppColor.azr2,
                    txtColor: AppColor.abyd,
                    fontSize: 20,
                    text: "Done",
                    margin: EdgeInsets.symmetric(horizontal: 25),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    ;
  }
}
