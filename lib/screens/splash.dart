import 'package:cairo_farma/screens/login.dart';
import 'package:cairo_farma/screens/welcome.dart';
import 'package:easy_splash_screen/easy_splash_screen.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  SplashPage({Key? key}) : super(key: key);

  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) {
    return EasySplashScreen(
      logo: Image.asset('assets/logo.png'),
      logoWidth: 384,
      backgroundColor: Colors.white,
      showLoader: false,
      navigator: Welcome(),
      durationInSeconds: 3,
    );
  }
}
