// ignore_for_file: unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import 'package:open_foshion/core/Model/class.dart';
import 'package:open_foshion/features/Home/Cubit/like_cubit.dart';
import 'package:open_foshion/features/checkOut/view/check_out_view.dart';



class ItemCard extends StatelessWidget {
  final Model product;

  const ItemCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Checkout(
                  product: product,
                )));
              },
              child: Card(
                color: Colors.white,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(21),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(21),
                  child: Image.asset(
                    product.image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
        ),

        Positioned(
          bottom: 60,
          right: 5,
          child: BlocBuilder<LikeCubit, bool>(
            builder: (context, isLiked) {
              return IconButton(
                onPressed: () {
                  context.read<LikeCubit>().Change();
                },
                icon: Icon(
                  isLiked
                      ? Icons.favorite
                      : Icons.favorite_outline,
                  color: Colors.red,
                  size: 23,
                ),
              );
            },
          ),
        ),
        
        Positioned(
          bottom: 10,
          right: 20,
          child: 
        Row(
         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Text("Price",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.white
            ),),

                  Gap(15),

            Text(("${product.price}") ,
        style: TextStyle(
          color: Colors.red[300],
          fontWeight: FontWeight.bold,
          fontSize: 17
        ),)
          ],
        ),
        ) 
      ],
    );
  }
}
