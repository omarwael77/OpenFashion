import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Dilivary extends StatelessWidget {
  const Dilivary({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only
      (left: 10),
      child: Row(
        children: [
          Image.asset("assets/Delivery.png",
          height: 40,),
    
          Gap(8),
    
          Text("Dilivary",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.bold 
          ),),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only
            (right: 10),
            child: Text("Free",style: TextStyle(
              fontSize: 22,
              color: Colors.black54,
              fontWeight: FontWeight.bold
            ),),
          )
        ],
      ),
    );
  }
}
