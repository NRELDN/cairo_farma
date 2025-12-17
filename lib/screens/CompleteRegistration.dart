import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:cairo_farma/components/txtFormField.dart';
import 'package:cairo_farma/screens/done.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CompleteRegistration extends StatelessWidget {
  const CompleteRegistration({super.key});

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
        child: ListView(
          children: [
            Container(
              margin: EdgeInsets.only(top: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Complete the registration",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                        color: AppColor.eswdmtfe),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 9,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 46,
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColor.azr2,
                  ),
                ),
                SizedBox(
                  width: 8,
                ),
                Container(
                  width: 27,
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColor.azr2,
                  ),
                )
              ],
            ),
            SizedBox(
              height: 35,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                "Name",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: AppColor.eswd),
              ),
            ),
            Container(
              height: 38,
              margin: EdgeInsets.only(top: 6, right: 25, left: 25),
              child: TxtformfieldWithHint(
                color: AppColor.txtFormWithoutHint,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                "Name of the pharmacy",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: AppColor.eswd),
              ),
            ),
            Container(
              height: 38,
              margin: EdgeInsets.only(top: 6, right: 25, left: 25),
              child: TxtformfieldWithHint(
                color: AppColor.txtFormWithoutHint,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                "Pharmacy address",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: AppColor.eswd),
              ),
            ),
            Container(
              height: 38,
              margin: EdgeInsets.only(top: 6, right: 25, left: 25),
              child: TxtformfieldWithHint(
                color: AppColor.txtFormWithoutHint,
              ),
            ),
            SizedBox(
              height: 60,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                "Trade Register",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: AppColor.eswd),
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Row(
              children: [
                Container(
                  width: 260,
                  height: 30,
                  margin: EdgeInsets.symmetric(horizontal: 25),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: AppColor.bej,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 23, vertical: 9),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: AppColor.labnycomplete,
                        ),
                        child: Text("Attaching the file",
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Poppins',
                                color: AppColor.eswd)),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text("photo.jpg",
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Poppins',
                                color: AppColor.eswd)),
                      ),
                    ],
                  ),
                )
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                "Tax Card",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: AppColor.eswd),
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Row(
              children: [
                Container(
                  width: 260,
                  height: 30,
                  margin: EdgeInsets.symmetric(horizontal: 25),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: AppColor.bej,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 23, vertical: 9),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: AppColor.labnycomplete,
                        ),
                        child: Text("Attaching the file",
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Poppins',
                                color: AppColor.eswd)),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text("photo.jpg",
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Poppins',
                                color: AppColor.eswd)),
                      ),
                    ],
                  ),
                )
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                    margin: EdgeInsets.only(left: 15),
                    child: Checkbox(value: false, onChanged: null)),
                Text("I agree that the data entered is correct",
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                        color: AppColor.eswd)),
              ],
            ),
            SizedBox(
              height: 50,
            ),
            TextContainer(
              onTap: () {
                Get.to(() => Done());
              },
              height: 60,
              width: 355,
              color: AppColor.azr2,
              txtColor: AppColor.abyd,
              fontSize: 20,
              text: "Registration",
              margin: EdgeInsets.symmetric(horizontal: 25),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
