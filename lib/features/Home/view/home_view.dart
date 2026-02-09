import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:open_foshion/core/Model/Data.dart';
import 'package:open_foshion/features/Home/Cubit/like_cubit.dart';
import 'package:open_foshion/features/Home/widgts/item_cart.dart';
import 'package:open_foshion/features/Home/widgts/list_view.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const Icon(
          Icons.menu,
          size: 26,
          color: Colors.white,
        ),
        title: Image.asset("assets/Logo.png",
        width: 100,height: 100,),
        centerTitle: true,
        actions: const [
          Icon(Icons.search, size: 26, color: Colors.white),
          Gap(8),
          Icon(Icons.shopping_bag_outlined,
              size: 26, color: Colors.white),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Gap(20),

            Center(
              child: Column(
                children: [
                  
                  SvgPicture.asset(
                    'assets/October.svg',
                    width: 40,
                    height: 40,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),

                  Gap(10),
                  SvgPicture.asset(
                    'assets/Collection.svg',
                    width: 20,
                    height: 15,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ),

            const Gap(20),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0),
              child: SizedBox(
                width: screenWidth,
                height: screenHeight * 0.5,
                child: Image.asset(
                  "assets/cover1.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const Gap(10),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: Data.products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 5,
                crossAxisSpacing: 5,
                childAspectRatio: 0.6,
              ),
              itemBuilder: (context, index) {
                return BlocProvider(
                  create: (_) => LikeCubit(),
                  child: ItemCard(
                    product: Data.products[index],
                  ),
                );
              },
            ),

            const Gap(20),

            Center(
              child: Column(
                children: const [
                  Text(
                    "You May Also Like",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Gap(8),
                ],
              ),
            ),

            Container(
              width: screenWidth * 0.5,
              height: 2,
              color: Colors.white,
            ),

            const Gap(20),

            Listview_Model(
              screenHeight: screenHeight,
              screenWidth: screenWidth,
            ),
          ],
        ),
      ),
    );
  }
}
