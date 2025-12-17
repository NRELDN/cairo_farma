import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/components/txtFormField.dart';
import 'package:cairo_farma/screens/verificationCode.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Forgetpassword extends StatelessWidget {
  const Forgetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_outlined,
            size: 30,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(
              height: 36,
            ),
            Row(
              children: [
                Text("Password Recovery",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Poppins',
                        color: AppColor.eswd)),
              ],
            ),
            SizedBox(
              height: 14,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                      "Please enter your phone number to reset your password",
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Poppins',
                          color: AppColor.greytxt)),
                ),
              ],
            ),
            SizedBox(
              height: 14,
            ),
            Row(
              children: [
                Text("Your phone number",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
                        color: AppColor.eswd)),
              ],
            ),
            SizedBox(
              height: 14,
            ),
            Container(
              height: 50,
              child: TxtformfieldWithBorder(
                color: AppColor.abyd,
                keyboardType: TextInputType.number,
              ),
            ),
            SizedBox(
              height: 30,
            ),
            TextContainer(
              onTap: () {
                Get.to(() => Verificationcode());
              },
              height: 60,
              width: double.infinity,
              color: AppColor.azr2,
              txtColor: AppColor.abyd,
              fontSize: 14,
              text: "Reset Password",
              // margin: EdgeInsets.symmetric(horizontal: 25),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
