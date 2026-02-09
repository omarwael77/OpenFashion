import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:open_foshion/features/checkOut/cubit/count_cubit.dart';


class Count extends StatelessWidget {
  const Count({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountCubit, int>(
      builder: (context, count) {
        return Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.grey[300],
              child: IconButton(
                onPressed: () {
                  context.read<CountCubit>().increment();
                },
                icon: const Icon(
                  Icons.add,
                  size: 18,
                  color: Colors.black,
                ),
              ),
            ),

            const Gap(10),

            Text(
              count.toString(),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const Gap(10),

            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.grey[300],
              child: IconButton(
                onPressed: () {
                  context.read<CountCubit>().decrement();
                },
                icon: const Icon(
                  Icons.remove,
                  size: 18,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
