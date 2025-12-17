import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/components/txtFormField.dart';
import 'package:cairo_farma/screens/followUp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Updatepassword extends StatelessWidget {
  const Updatepassword({super.key});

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
                Text("Set a new password",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Poppins',
                        color: AppColor.eswd)),
              ],
            ),
            SizedBox(
              height: 8,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                      "Create a new password. Make sure it is different from the previous one for security",
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Poppins',
                          color: AppColor.greytxt)),
                ),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Text("Password",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
                        color: AppColor.eswd)),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 8),
              child: TxtformfieldWithHint(
                color: AppColor.abyd,
                hintText: "Enter your new password",
                hintStyle: TextStyle(
                  color: AppColor.txtFormHint,
                  fontSize: 14,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Row(
              children: [
                Text("Confirm Password",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
                        color: AppColor.eswd)),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 8),
              child: TxtformfieldWithHint(
                color: AppColor.abyd,
                obscureText: true,
                keyboardType: TextInputType.visiblePassword,
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColor.eswd, width: 3),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                hintText: "Re-enter the password",
                hintStyle: TextStyle(
                  color: AppColor.txtFormHint,
                  fontSize: 14,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
            SizedBox(
              height: 35,
            ),
            TextContainer(
              onTap: () {
                Get.to(() => Followup());
              },
              height: 50,
              width: double.infinity,
              color: AppColor.azr2,
              txtColor: AppColor.abyd,
              fontSize: 16,
              text: "Update Password",
              // margin: EdgeInsets.symmetric(horizontal: 25),
            ),
          ],
        ),
      ),
    );
  }
}
