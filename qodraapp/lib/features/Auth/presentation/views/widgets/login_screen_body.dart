import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:qodraapp/core/functions/error_bar_function.dart';
import 'package:qodraapp/core/functions/success_bar_function.dart';
import 'package:qodraapp/features/Auth/presentation/manager/cubits/auth_cubit/auth_cubit.dart';
import 'package:qodraapp/features/Auth/presentation/manager/cubits/auth_cubit/auth_sates.dart';
import 'package:qodraapp/features/Auth/presentation/views/widgets/login_form.dart';
import 'package:qodraapp/generated/l10n.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthSates>(
      listener: (context, state) {
        if (state is AuthLoading) {
          setState(() {
            isLoading = true; 
          });
        } else if (state is AuthFaluire) {
           setState(() {
            isLoading = false ;
          });
          final String msg = state.errorMessage == 'phone or number' ? S.of(context).wrong_credentials : S.of(context).user_not_found; 
          buildErrorBar(context, msg);
        } else {
          setState(() {
            isLoading = false ;
          });
          buildSuccessBar(context, S.of(context).login_success);
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: isLoading,
          child: const SingleChildScrollView(child: 
           LoginForm()),
        );
      },
    );
  }
}

