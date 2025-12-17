import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/screens/updatePassword.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Resetpassword extends StatelessWidget {
  const Resetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_outlined,
            size: 40,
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
                Text("Reset Password",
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
                      "Your password has been successfully reset. Click Confirm to set a new password",
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Poppins',
                          color: AppColor.greytxt)),
                ),
              ],
            ),
            SizedBox(
              height: 30,
            ),
            TextContainer(
              onTap: () {
                Get.to(() => Updatepassword());
              },
              height: 55,
              width: double.infinity,
              color: AppColor.azr2,
              txtColor: AppColor.abyd,
              fontSize: 16,
              text: "Confirmation",
              // margin: EdgeInsets.symmetric(horizontal: 25),
            ),
          ],
        ),
      ),
    );
  }
}
