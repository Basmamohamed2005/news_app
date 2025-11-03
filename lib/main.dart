import 'package:flutter/material.dart';
import 'package:newsapp/core/theme/app_theme.dart';
import 'package:newsapp/home/home_screen.dart';
import 'package:newsapp/ui/splash_screen.dart';
import 'package:newsapp/ui/view_full_articels.dart';

void main(){
  runApp(MyApp());
}
class  MyApp extends StatefulWidget {
  const MyApp ({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,


      routes:{
        HomeScreen.routeName: (_)=>HomeScreen(),
        SplashScreen.routeName:(_)=>SplashScreen(),

      },
      initialRoute: SplashScreen.routeName,

    );
  }
}
