import 'package:flutter/material.dart';
import 'package:islami_app/ui/providers/theme_provider.dart';
import 'package:provider/provider.dart';
import '../../utils/app_assets.dart';
import '../home/home.dart';

class Splash extends StatefulWidget {
  static const String routeName = "splash";
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  late ThemeProvider themeProvider;
  @override
  void initState() {
    super.initState();
    Future.delayed(
        Duration(seconds: 4),
            () {
          Navigator.pushReplacementNamed(context, Home.routeName);
    });
  }
  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of(context);
    return Scaffold(
      body: Image.asset(themeProvider.splashScreen,),
    );
  }
}
