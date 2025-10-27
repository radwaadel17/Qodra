import 'package:flutter/material.dart';
import 'package:qodraapp/core/utlis/screen_size.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({super.key});
 
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.screenHeight * 0.5,
      child: const Stack(
        children: [
          Column(
            children: [
              
            ],
          )
        ],
      ),
    );
  }
}
