import 'package:flutter/material.dart';
import 'package:qodraapp/core/widgets/custom_app_bar.dart';


class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          CustomAppBar()
        ],
      ),
    );
  }
}

