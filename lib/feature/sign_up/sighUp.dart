import 'package:firebase/core/services/get_it_services.dart';
import 'package:firebase/feature/auth/cubit/sign_up_cubit.dart';
import 'package:firebase/feature/auth/domain/entity/repos/auth_repo.dart';
import 'package:firebase/feature/auth/ui/views/widgets/signUp_view_body_bloc_consumer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Sighup extends StatelessWidget {
  static const String routeName = '/signUp';
  const Sighup({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(
        getIt.get<AuthRepo>(),
      ),
      child:SignupViewBodyBlocConsumer(),
    );
  }
}