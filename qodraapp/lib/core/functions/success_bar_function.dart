import 'package:flutter/material.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

void buildSuccessBar(BuildContext context, String msg) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(
      msg,
      style: AppTextStyles.text14Medium,
    ),
    backgroundColor: Colors.green,
  ));
}
