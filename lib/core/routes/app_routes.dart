import 'package:firebase/core/routes/routes.dart';
import 'package:firebase/feature/auth/domain/entity/userEntity.dart';
import 'package:firebase/feature/auth/ui/views/ui/chat_screen.dart';
import 'package:firebase/feature/auth/ui/views/ui/conversation_screen.dart';
import 'package:firebase/feature/chats/cubit/chat_cubit.dart';
import 'package:firebase/feature/chats/cubit/home_cubit.dart';
import 'package:firebase/feature/login/login.dart';
import 'package:firebase/feature/sign_up/sighUp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // case Routes.Splash:
      //   return MaterialPageRoute(builder: (_) => const OnBoardingScreen());
      case Routes.signUp:
        return MaterialPageRoute(builder: (_) => const Sighup());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => const Login());
      case Routes.chat:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => HomeCubit(),
            child: const ChatScreen(),
          ),
        );
      case ConversationScreen.routeName:
        final user = settings.arguments as Userentity;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => ChatCubit(),
            child: ConversationScreen(user: user),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
