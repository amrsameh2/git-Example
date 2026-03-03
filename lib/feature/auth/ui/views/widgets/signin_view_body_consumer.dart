import 'package:firebase/core/helper_functions/buid_bar.dart';
import 'package:firebase/core/routes/routes.dart';
import 'package:firebase/core/widget/cusom_progress_hub.dart';
import 'package:firebase/feature/auth/cubit/sign_in_cubit.dart';
import 'package:firebase/feature/login/ui/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SigninViewBodyConsumer extends StatelessWidget {
  const SigninViewBodyConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInCubit, SignInState>(
      listener: (context, state) {
        if (state is SignInSuccess) {
          Navigator.pushNamed(context, Routes.chat);
        }

        if (state is SigninFailture) {
          showBar(context, state.message);
        }
      },
      builder: (context, state) {
        return CustomProgressHud(
          isLoading: state is SigninLoading ? true : false,
          child: const LoginScreen(),
        );
      },
    );
  }
}
