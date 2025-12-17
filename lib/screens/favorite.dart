import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:flutter/material.dart';

class Favorite extends StatelessWidget {
  Favorite({super.key});
  var coffeeList = [
    {
      "image": "assets/images/image1.png",
      "title": "Accu-check Active \n Test Strip",
      "price": 150,
    },
    {
      "image": "assets/images/image1.png",
      "title": "Accu-check Active \n Test Strip",
      "price": 150,
    },
    {
      "image": "assets/images/image1.png",
      "title": "Accu-check Active \n Test Strip",
      "price": 150,
    },
    {
      "image": "assets/images/image1.png",
      "title": "Accu-check Active \n Test Strip",
      "price": 150,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_outlined, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Favorite',
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.w700, fontSize: 20),
        ),
        elevation: 0,
      ),
      body: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 15,
            ),
            itemCount: coffeeList.length,
            itemBuilder: (context, index) => HomeCard(
              onTap: () {
                // Get.to(() => CoffeeDetails(
                //       image: coffeeList[index]["image"],
                //       title: coffeeList[index]["title"],
                //       sub: coffeeList[index]["description"],
                //       price: coffeeList[index]["price"],
                //       rate: coffeeList[index]["rate"],
                //     ));
              },
              assetName: "${coffeeList[index]["image"]}",
              txtRate: "${coffeeList[index]["rate"]}",
              txtTitle: "${coffeeList[index]["title"]}",
              txtSubTitle: "${coffeeList[index]["description"]}",
              txtPrice: " ${coffeeList[index]["price"]}",
              starColor: AppColor.asfr,
            ),
          )),
    );
    ;
  }
}
