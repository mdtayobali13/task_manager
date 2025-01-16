import 'package:flutter/material.dart';
import 'package:task_manager/presentaition/screens/auth/auth_screen.dart';
import 'package:task_manager/presentaition/utils/cons_color.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: ConstColor.backgroundColors
      ),
      home: AuthScreen(),
    );
  }
}
