import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class promCode extends StatelessWidget {
  const promCode({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only
      (left: 10),
      child: Row(
        children: [
          Image.asset("assets/Promo_code.png",
    
          height: 50,),
    
          Gap(8),
    
          Text("Add Promo Code",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.bold 
          ),)
        ],
      ),
    );
  }
}