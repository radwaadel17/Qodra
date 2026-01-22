import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qodraapp/core/services/shared_perefrences.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/Auth/presentation/views/widgets/login_screen_body.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        bool isSelectedLag = SharedPrefs.getBool(selectedLang);
        if (isSelectedLag == false) {
          Navigator.pop(context);
          return true;
        } else {
          SystemNavigator.pop();
          return false;
        }
      },
      child: GestureDetector(
        onTap: (){
         FocusScope.of(context).unfocus();
        },
        child: const Scaffold(
          body: LoginViewBody(),
        ),
      ),
    );
  }
}
