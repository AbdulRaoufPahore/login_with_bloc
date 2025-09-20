import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc_state_management/auth/login_screen.dart';
import 'package:login_bloc_state_management/bloc/auth_bloc.dart';
import 'package:login_bloc_state_management/bloc/auth_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(AuthRepository()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(useMaterial3: false),

        title: "Login with Authentication BLoC State Managemet",
        home: LoginScreen(),
      ),
    );
  }
}
