import 'package:flutter/material.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class CarRowDatails extends StatelessWidget {
  const CarRowDatails({
    super.key, required this.txt1, required this.txt2,
  });
  final String txt1  ;
  final String txt2  ; 
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(txt1,
            style: AppTextStyles.text12Regular),
        Text(txt2, style: AppTextStyles.text12Regular),
      ],
    );
  }
}