import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/components/txtFormField.dart';
import 'package:cairo_farma/screens/resetPassword.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Verificationcode extends StatefulWidget {
  const Verificationcode({super.key});

  @override
  State<Verificationcode> createState() => _VerificationcodeState();
}

class _VerificationcodeState extends State<Verificationcode> {
  List<TextEditingController> controllers =
      List.generate(5, (_) => TextEditingController());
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
                Text("Verify your phone number",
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
            Row(
              children: [
                Expanded(
                  child: Text(
                      "We have sent a message with a verification code, please check it to complete the password recovery",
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(5, (index) {
                return textFieldOTP(
                  first: index == 0,
                  last: index == 4,
                  controller: controllers[index],
                );
              }),
            ),
            SizedBox(
              height: 30,
            ),
            TextContainer(
              onTap: () {
                Get.to(() => Resetpassword());
              },
              height: 50,
              width: double.infinity,
              color: AppColor.azr2,
              txtColor: AppColor.abyd,
              fontSize: 16,
              text: "Code Verification",
              // margin: EdgeInsets.symmetric(horizontal: 25),
            ),
            SizedBox(
              height: 35,
            ),
            Row(
              children: [
                Text("Didn't get the verification code yet?",
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Poppins',
                        color: AppColor.greytxt)),
                SizedBox(
                  width: 10,
                ),
                Text("Resend code",
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Poppins',
                        color: AppColor.a7mr)),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget textFieldOTP(
      {required bool first,
      required bool last,
      required TextEditingController controller}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.abyd,
        borderRadius: BorderRadius.circular(10),
      ),
      height: MediaQuery.of(context).size.shortestSide * 0.13,
      child: AspectRatio(
        aspectRatio: 1.0,
        child: TextFormField(
          controller: controller,
          autofocus: true,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          keyboardType: TextInputType.number,
          maxLength: 1,
          onChanged: (value) {
            if (value.length == 1 && !last) {
              FocusScope.of(context).nextFocus();
            } else if (value.isEmpty && !first) {
              FocusScope.of(context).previousFocus();
            }
          },
          decoration: const InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            counter: Offstage(),
          ),
        ),
      ),
    );
  }
}
