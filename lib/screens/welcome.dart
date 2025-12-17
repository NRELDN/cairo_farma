import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/screens/login.dart';
import 'package:cairo_farma/screens/signUp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
              child: ImageContainer(
            assetName: "assets/images/welcome.png",
            height: 335,
            width: 335,
          )),
          Container(
            margin: EdgeInsets.only(bottom: 5),
            child: Text(
              "Cairo Pharma",
              style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                  color: AppColor.azr2),
            ),
          ),
           
          Container(
            margin: EdgeInsets.only(top: 142),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextContainer(
                  onTap: () {
                    Get.to(() => LogIn());
                  },
                  height: 60,
                  width: 160,
                  color: AppColor.azr2,
                  txtColor: AppColor.abyd,
                  fontSize: 20,
                  text: "Login",
                  margin: EdgeInsets.all(0),
                ),
                SizedBox(width: 10),
                TextContainer(
                  onTap: () {
                    Get.to(() => SignUp());
                  },
                  height: 60,
                  width: 160,
                  color: AppColor.abyd,
                  txtColor: AppColor.eswdmtfe,
                  fontSize: 20,
                  text: "Sign Up",
                  margin: EdgeInsets.all(0),
                ),
              ],
            ),
          )
        ],
      )),
    );
  }
}
