import 'package:flutter/material.dart';
import 'package:gap/gap.dart';


class elevatedModel extends StatelessWidget {
  const elevatedModel({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
     required this.widget,
     required this.onPressed
  });

  final double screenWidth;
  final double screenHeight;
  final Widget widget;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: screenWidth,
      height: screenHeight*0.075,
      child: ElevatedButton(onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white
      ),
       child:  widget
       ),
    );
  }
}
