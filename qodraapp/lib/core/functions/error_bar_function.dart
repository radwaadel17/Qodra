
  import 'package:flutter/material.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';

void buildErrorBar(BuildContext context, String msg) {
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg) , backgroundColor: AppColors.main,)
    );
  }
void buildSuccessBar(BuildContext context, String msg) {
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg) , backgroundColor: Colors.green,)
    );
  }