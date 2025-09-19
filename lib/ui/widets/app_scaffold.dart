import 'package:flutter/material.dart';
import 'package:islami_app/ui/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class AppScaffold extends StatefulWidget {
  final Widget? body;
  final String? appBarTitle;
  final Widget? bottomNavigationBar;
  const AppScaffold({super.key,this.body,this.appBarTitle,this.bottomNavigationBar});

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold> {
  late ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of(context);
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(
              themeProvider.mainBackground
          ))),
      child: Scaffold(
        body: widget.body,
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: Text(widget.appBarTitle ?? "", style: Theme
                .of(context)
                .textTheme
                .labelLarge,),
            centerTitle: true,
          ),
        bottomNavigationBar: widget.bottomNavigationBar,

      ),
    );
  }
}
