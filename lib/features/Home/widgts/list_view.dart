// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';

import 'package:open_foshion/core/Model/Data.dart';

class Listview_Model extends StatelessWidget {
   const Listview_Model({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
  });

  final double screenHeight;
  final double screenWidth;

  

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: screenHeight * 0.5,
      width: screenWidth,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => const SizedBox(width: 20),
        itemCount: Data.Cavers.length,
        itemBuilder: (context, index) {
          return SizedBox(
            width: screenWidth * 0.8, 
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                         Data.Cavers[index],
                         fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
