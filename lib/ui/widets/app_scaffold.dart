import 'package:flutter/material.dart';
import '../utils/app_assets.dart';
import '../utils/app_colors.dart';
import '../utils/app_style.dart';

class AppScaffold extends StatelessWidget {
  final Widget? body;
  final String? appBarTitle;
  final Widget? bottomNavigationBar;
  const AppScaffold({super.key,this.body,this.appBarTitle,this.bottomNavigationBar});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppAssets.lightBackground))),
      child: Scaffold(
          body: body,
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: Text(appBarTitle??"",style: AppStyle.appBarStyle,),
            centerTitle: true,
          ),
          bottomNavigationBar: bottomNavigationBar,

      ),
    );
  }
}
