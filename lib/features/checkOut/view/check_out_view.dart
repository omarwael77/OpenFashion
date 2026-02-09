// ignore_for_file: strict_top_level_inference, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gap/gap.dart';
import 'package:open_foshion/core/Model/class.dart';
import 'package:open_foshion/features/Adress/view/adress_view.dart';
import 'package:open_foshion/features/Shered/elevetedModel.dart';
import 'package:open_foshion/features/checkOut/cubit/count_cubit.dart';
import 'package:open_foshion/features/checkOut/widgets/Dilivary.dart';
import 'package:open_foshion/features/checkOut/widgets/count.dart';
import 'package:open_foshion/features/checkOut/widgets/promCode.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key,
   required this.product,
  });
  final Model product;
  @override
  Widget build(BuildContext context) {
      double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return  Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,

        leading:IconButton(onPressed: (){
          Navigator.pop(context);
            },
         icon: Icon(Icons.arrow_back
        ,size: 30,color: Colors.black,)),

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
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Gap(20),
            Center(
              child: Column(
                children: [
                  Text(
                    "CheckOut",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 25,
                    fontWeight: FontWeight.bold
                  ),),
                  const Gap(8),
                  Container(
                    width: screenWidth*0.5,
                    height: 2,
                    color: Colors.black,
                  )
                ],
              ),
            ),
              const Gap(10),
              Padding(
                padding: const EdgeInsets.only
                (left: 8.0),
                child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [       
        Container(
          width: screenWidth * 0.29,
          height: screenHeight * 0.29,
          child: Image.asset(
            product.image,
            fit: BoxFit.contain,
          ),
        ),
        Gap(20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "lamerei",
              style: TextStyle(
                fontSize: 17,
                color: Colors.black54,
                fontWeight: FontWeight.bold,
              ),
            ),
            Gap(8),
            Text(
              "Recycle Boucle Knit\n Cardigan Pink",
              style: TextStyle(
                fontSize: 15,
              color: Colors.black),
            ),
            Gap(12),
            Count(),
             Gap(10),
            Text("${product.price}\$",style: TextStyle(
              color: Colors.red[300],
              fontWeight: FontWeight.bold,
              fontSize: 19
            ),),  
          ],
        )
      ],
    ),  
     ),
     Container(
              width: screenWidth,height: 1,
              color: Colors.black,
            ),
            Gap(10),
            promCode(),
            Gap(8),
             Container(
              width: screenWidth,height: 1,
              color: Colors.black,
            ),
              Gap(8),
            Dilivary(),
            Gap(8),
             Container(
              width: screenWidth,height: 1,
              color: Colors.black,
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only
              (left: 10,bottom: 10),
              child: Row(
                children: [
                Text("Est.Total",style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.bold
                ),),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only
                  (right: 10,bottom: 10),
                  child:BlocBuilder<CountCubit, int>(
  builder: (context, count) {
    final totalPrice = product.price * count;

    return Text(
      "$totalPrice\$",
      style: const TextStyle(
        color: Colors.red,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    );
  },
),

                )
              ],),
            ),
            Padding(
              padding: const EdgeInsets.only
              (bottom: 5),
              child: elevatedModel(
                screenWidth: screenWidth,
                 screenHeight: screenHeight,
                 onPressed: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>Adress()));
                 },
                 widget: Row(
        mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag_outlined,
            size: 27,color: Colors.white,),
            Gap(5),
            Text("Check-Out",style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold
            ),)
          ],
         ),),
            ) 
        ], 
      )
    );
  }
}



