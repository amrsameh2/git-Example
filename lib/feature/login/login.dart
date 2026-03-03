import 'package:firebase/core/services/get_it_services.dart';
import 'package:firebase/feature/auth/cubit/sign_in_cubit.dart';
import 'package:firebase/feature/auth/domain/entity/repos/auth_repo.dart';
import 'package:firebase/feature/auth/ui/views/widgets/signin_view_body_consumer.dart';
import 'package:firebase/feature/login/ui/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Login extends StatelessWidget {
  static const String routeName = '/login';
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInCubit(getIt.get<AuthRepo>()),
      child: SigninViewBodyConsumer(),
    );
  }
}
