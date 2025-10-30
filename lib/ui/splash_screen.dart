import 'package:flutter/material.dart';
import 'package:newsapp/home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  static String routeName="Spalsh screen";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2)).then((_){
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: Image.asset("assets/images/news_logo.png")),
        Image.asset("assets/images/news_branding.png" ,width: MediaQuery.sizeOf(context).width*0.7,),

      ],
    );
  }
}
