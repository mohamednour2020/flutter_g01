import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_g01/data/requests/popular_request.dart';
import 'package:flutter_g01/presentation/cubits/popular_cubit/popular_cubit.dart';
import 'package:flutter_g01/presentation/screens/home_screen.dart';
import 'package:flutter_g01/presentation/widgets/home_widget.dart';

import 'presentation/screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: BlocProvider(
        create: (context) => PopularCubit(),
        child: MyHomePage(userName: "Nour"),
      ),
    );
  }
}
