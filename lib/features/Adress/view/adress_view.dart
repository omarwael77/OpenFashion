import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_foshion/features/Adress/widgts/TextFiledModle.dart';
import 'package:open_foshion/features/Shered/elevetedModel.dart';
import 'package:open_foshion/features/success/view/success_view.dart';

class Adress extends StatelessWidget {
  const Adress({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back,
              size: 30, color: Colors.black),
        ),
        title: Image.asset("assets/Logo.png",
        width: 100,height: 100,
        color: Colors.black,),
        centerTitle: true,
        actions: const [
          Icon(Icons.search, size: 26, color: Colors.black),
          Gap(8),
          Icon(Icons.shopping_bag_outlined,
              size: 26, color: Colors.black),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Gap(10),
            Center(
              child: Column(
                children: [
                  Text(
                    "Add shipping Adress",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(8),
                  Container(
                    width: screenWidth * 0.5,
                    height: 2,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            Gap(25),
            Row(
              children: [
                Expanded(
                  child: TextField_Model(title: "First-Name"),
                ),
                const Gap(25),
                Expanded(
                  child: TextField_Model(title: "Last-Name"),
                ),
              ],
            ),
            Gap(25),
            TextField_Model(title: "Adress"),
            Gap(25),
            TextField_Model(title: "City"),
            Gap(25),
            Row(
              children: [
                Expanded(
                  child: TextField_Model(title: "State"),
                ),
                const Gap(25),
                Expanded(
                  child: TextField_Model(title: "Zip Code"),
                ),
              ],
            ),
            Gap(25),
            TextField_Model(title: "Phone number"),

            
            Gap(90),

            Padding(
  padding: const EdgeInsets.only(bottom: 5),
  child: elevatedModel(
    screenWidth: screenWidth,
    screenHeight: screenHeight,
    onPressed: () {
      showPaymentSuccessDialog(context, screenWidth, screenHeight);
    },
    widget: const Text(
      "Pay Now",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

          ],
        ),
      ),
    );
  }
}
