import 'package:flutter/material.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child:  CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Text('hi lklkdlkslkls'),
        )
      ],
      ),
    );
  }
}