import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qodraapp/features/Auth/presentation/views/widgets/login_screen_body.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async{ 
        //لو اليوزر لسه جديد هيرجع ل welcome لو لا هيقفل
        SystemNavigator.pop();
        return false;
       },
      child: const Scaffold(
        body: LoginViewBody(),
      ),
    );
  }
}//Radwa123#