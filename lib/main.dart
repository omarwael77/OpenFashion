
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:open_foshion/features/Home/view/home_view.dart';
import 'package:open_foshion/features/checkOut/cubit/count_cubit.dart';

void main() {
  runApp( openFashion());
}

class openFashion extends StatelessWidget {
  const openFashion({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => CountCubit(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Home(),
      ),
    );
  }
}
