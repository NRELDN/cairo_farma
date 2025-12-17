import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/components/txtFormField.dart';
import 'package:cairo_farma/screens/HPbotBar.dart';
import 'package:cairo_farma/screens/forgetPassword.dart';
import 'package:cairo_farma/screens/home.dart';
import 'package:cairo_farma/screens/signUp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Center(
              child: Container(
                margin: EdgeInsets.only(bottom: 26, top: 95),
                child: Text(
                  "Login here",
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
                "Welcome back you’ve \n been missed!",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 20,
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
                    hintText: "Email",
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Txtformfield(
                    hintText: "Password",
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: true,
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        child: InkWell(
                          onTap: () {
                            Get.to(() => Forgetpassword());
                          },
                          child: Text(
                            "Forgot your password?",
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Poppins',
                                color: AppColor.azr2),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  TextContainer(
                    onTap: () {
                      Get.to(() => HomePage());
                    },
                    height: 60,
                    width: 355,
                    color: AppColor.azr2,
                    txtColor: AppColor.abyd,
                    fontSize: 20,
                    text: "Sign in",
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
                Get.to(() => SignUp());
              },
              child: Container(
                child: Text(
                  "Create new account",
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
