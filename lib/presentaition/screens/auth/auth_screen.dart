import 'package:flutter/material.dart';
import 'package:task_manager/presentaition/screens/login_screen.dart';
import 'package:task_manager/presentaition/screens/signup_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool loginAndSingUp = true;

  void to(){
    setState(() {
      loginAndSingUp=!loginAndSingUp;
    });
  }

  @override
  Widget build(BuildContext context) {
    if(loginAndSingUp){
      return LoginScreen(show: () { to();},);
    }
    else{
        return SignUpScreen(show: () {to();},);
      }
  }
}
