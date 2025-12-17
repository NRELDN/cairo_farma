import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/components/txtFormField.dart';
import 'package:cairo_farma/screens/CompleteRegistration.dart';
import 'package:cairo_farma/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Center(
              child: Container(
                margin: EdgeInsets.only(bottom: 6, top: 94),
                child: Text(
                  "Create Account",
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                      color: AppColor.azr2),
                ),
              ),
            ),
            Container(
              child: Text(
                "Create an account so you can explore all the \n existing jobs",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                    color: AppColor.eswdmtfe),
              ),
            ),
            SizedBox(
              height: 78,
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  Txtformfield(
                    hintText: "Password",
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: true,
                  ),
                  SizedBox(
                    height: 26,
                  ),
                  Txtformfield(
                    hintText: "Email",
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(
                    height: 26,
                  ),
                  Txtformfield(
                    hintText: "Confirm Password",
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: true,
                  ),
                  SizedBox(
                    height: 53,
                  ),
                  TextContainer(
                    onTap: () {
                      Get.to(() => CompleteRegistration());
                    },
                    height: 60,
                    width: 355,
                    color: AppColor.azr2,
                    txtColor: AppColor.abyd,
                    fontSize: 20,
                    text: "Sign Up",
                    margin: EdgeInsets.all(0),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 38,
            ),
            InkWell(
              onTap: () {
                Get.to(() => LogIn());
              },
              child: Container(
                child: Text(
                  "Already have an account",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                      color: AppColor.eswdmtfe),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
