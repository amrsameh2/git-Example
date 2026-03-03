import 'package:firebase/core/helper_functions/buid_bar.dart';
import 'package:firebase/core/routes/routes.dart';
import 'package:firebase/feature/auth/cubit/sign_up_cubit.dart';
import 'package:firebase/feature/sign_up/ui/signUp_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignupViewBodyBlocConsumer extends StatelessWidget {
  const SignupViewBodyBlocConsumer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is signUpSuccess) {
        Navigator.pushReplacementNamed(context, Routes.chat);
        }
        if (state is signUpFailure) {
          showBar(context, state.message);
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is signUpLoading ? true : false,
          child: const signUpScreen(),
        );
      },
    );
  }
}