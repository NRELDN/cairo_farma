import 'package:cairo_farma/components/colors.dart';
import 'package:flutter/material.dart';

class IConContainer extends StatelessWidget {
  IconData? icon;
  Color? color;
  double? size;
  void Function()? onTap;

  IConContainer({
    super.key,
    this.icon,
    this.color,
    this.size,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF21262E),
                  Color.fromARGB(99, 33, 38, 46),
                ])),
        child: Icon(
          icon,
          color: color,
          size: size,
        ),
      ),
    );
  }
}

class ImageContainer extends StatelessWidget {
  double? height;
  double? width;
  EdgeInsetsGeometry? margin;
  EdgeInsetsGeometry? padding;
  String? assetName;
  Widget? child;
  ImageContainer(
      {super.key,
      this.height,
      this.width,
      this.margin,
      this.padding,
      this.assetName,
      this.child});

  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image:
              DecorationImage(image: AssetImage(assetName!), fit: BoxFit.fill)),
      child: child,
    );
  }
}

class ImageButtonContainer extends StatelessWidget {
  double? height;
  double? width;
  EdgeInsetsGeometry? margin;
  EdgeInsetsGeometry? padding;
  String? assetName;
  void Function()? onTap;
  ImageButtonContainer({
    super.key,
    this.height,
    this.width,
    this.margin,
    this.padding,
    this.assetName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF21262E),
                  Color(0xFF141921),
                ])),
        child: Image.asset(
          assetName!,
          color: const Color(0xFFC67C4E),
          height: 30,
          width: 30,
        ),
      ),
    );
  }
}

class TextContainer extends StatelessWidget {
  double? height;
  double? width;
  EdgeInsetsGeometry? margin;
  EdgeInsetsGeometry? padding;
  String? text;
  double? fontSize;
  Color? color;

  Color? txtColor;
  void Function()? onTap;
  TextContainer({
    super.key,
    this.height,
    this.width,
    this.margin,
    this.padding,
    this.text,
    this.fontSize,
    this.color,
    this.txtColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        padding: padding,
        margin: margin,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)), color: color),
        child: Center(
          child: Text(
            text!,
            style: TextStyle(
                color: txtColor,
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins'),
          ),
        ),
      ),
    );
  }
}

class HomeCard extends StatelessWidget {
  String? assetName;
  String? txtRate;
  String? txtTitle;
  String? txtSubTitle;
  String? txtPrice;
    Color? starColor;
  void Function()? onTap;
  HomeCard({
    super.key,
    this.assetName,
    this.txtRate,
    this.txtTitle,
    this.txtSubTitle,
    this.txtPrice,
    this.starColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10, right: 10, left: 10),
        height: 240,
        width: 170,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10), color: AppColor.abyd),
        child: Column(
          children: [
            Container(
              height: 130,
              // width: double.infinity,
              // margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: AppColor.romadyswr,
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                      image: AssetImage(assetName!), fit: BoxFit.contain)),
            ),
            Container(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Row(children: [
                      Container(
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            txtTitle!,
                            style: const TextStyle(
                                color: AppColor.eswd,
                                fontSize: 10,
                                fontWeight: FontWeight.w400),
                          )),
                    ]),
                    SizedBox(
                      height: 8,
                    ),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                children: [
                                  Text(
                                    txtPrice!,
                                    style: const TextStyle(
                                        color: AppColor.ko7ly,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    " EGP",
                                    style: const TextStyle(
                                        color: AppColor.ko7ly,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              )),
                          Container(
                              height: 22,
                              width: 42,
                              // padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      bottomLeft: Radius.circular(20)),
                                  color: starColor),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 5,
                                  ),
                                  const Icon(
                                    Icons.star,
                                    color: Colors.white,
                                    size: 15,
                                  ),
                                ],
                              )),
                        ]),
                  ]),
            ),
          ],
        ),
      ),
    );
  }
}
