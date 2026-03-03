import 'package:firebase/core/routes/app_routes.dart';
import 'package:firebase/core/routes/routes.dart';
import 'package:firebase/core/services/custom_bloc_observer.dart';
import 'package:firebase/core/services/get_it_services.dart';
import 'package:firebase/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = CustomBlocObserver();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(),
      // home: const signUpScreen(),
      debugShowCheckedModeBanner: false,
      initialRoute: FirebaseAuth.instance.currentUser != null
          ? Routes.chat
          : Routes.signUp,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
