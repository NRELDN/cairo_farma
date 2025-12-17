import 'package:cairo_farma/components/colors.dart';
import 'package:cairo_farma/components/responsiveContainer.dart';
import 'package:flutter/material.dart';

class Product extends StatefulWidget {
  const Product({super.key});

  @override
  State<Product> createState() => _ProductState();
}

class _ProductState extends State<Product> {
  final List<String> letters =
      List.generate(26, (index) => String.fromCharCode(65 + index));
  String? selectedLetter;
  final Map<String, List<Map<String, dynamic>>> productsByLetter = {
    'A': [
      {
        "image": "assets/images/image2.png",
        "title": "Accu-check Active \n Test Strip",
        "price": 150
      },
      {
        "image": "assets/images/image2.png",
        "title": "Aspirin 500mg",
        "price": 75
      },
    ],
    'B': [
      {
        "image": "assets/images/image2.png",
        "title": "Bepanthen Cream",
        "price": 200
      },
      {
        "image": "assets/images/image2.png",
        "title": "Bisolvon Syrup",
        "price": 100
      },
    ],
    'C': [
      {
        "image": "assets/images/image2.png",
        "title": "Bepanthen Cream",
        "price": 200
      },
      {
        "image": "assets/images/image2.png",
        "title": "Bisolvon Syrup",
        "price": 100
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_outlined, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Product',
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.w700, fontSize: 20),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          // ثابت أعلى الشاشة
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                // حقل البحث
                Expanded(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: const Color.fromARGB(255, 255, 255, 255),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(204, 158, 158, 158)
                                .withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 14,
                            offset: const Offset(0, 3),
                          )
                        ]),
                    child: TextFormField(
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(50)),
                        ),
                        prefixIcon: Icon(Icons.search,
                            color: Color(0xFF52555A), size: 20),
                        hintText: "Search Medicine & Healthcare products",
                        hintStyle:
                            TextStyle(color: Color(0xFF52555A), fontSize: 13),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                // القائمة المنسدلة
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(50)),
                        color: Color.fromARGB(255, 255, 255, 255),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 14,
                            offset: const Offset(0, 3),
                          )
                        ],
                        border: Border(
                          bottom: BorderSide(
                            color: Color(0xFF52555A),
                            width: 1,
                          ),
                        )),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedLetter,
                        hint: const Text("Select",
                            style: TextStyle(
                                color: Color(0xFF52555A), fontSize: 18)),
                        icon: const Icon(Icons.arrow_drop_down,
                            color: Color(0xFF52555A)),
                        isExpanded: true,
                        items: letters.map((String letter) {
                          return DropdownMenuItem<String>(
                            value: letter,
                            child: Text(letter),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            selectedLetter = newValue;
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // قائمة المنتجات القابلة للتمرير
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: productsByLetter.entries.map((entry) {
                String letter = entry.key;
                List<Map<String, dynamic>> products = entry.value;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(letter,
                          style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black)),
                    ),
                    SizedBox(
                      height: 220,
                      width: double.infinity,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          var product = products[index];
                          return HomeCard(
                            onTap: () {
                              // Navigate to product details if needed
                            },
                            assetName: product["image"],
                            txtTitle: product["title"],
                            txtPrice: product["price"].toString(),
                            starColor: AppColor.romady,
                          );
                        },
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
