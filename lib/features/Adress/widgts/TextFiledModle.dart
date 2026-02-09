import 'package:flutter/material.dart';

class TextField_Model extends StatelessWidget {

  final String title;
  const TextField_Model({
    super.key,
    required this.title
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(10),
        hintText: title,
        hintStyle: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black54
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.black,width: 1
          )
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.black,width: 1
          )
    
        )
      ),
    );
  }
}