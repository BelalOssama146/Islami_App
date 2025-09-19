import 'package:flutter/material.dart';
import 'package:islami_app/ui/providers/language_provider.dart';
import 'package:islami_app/ui/providers/theme_provider.dart';
import 'package:islami_app/ui/utils/app_style.dart';
import 'package:islami_app/ui/utils/extensions/build_context_extension.dart';
import 'package:provider/provider.dart';

class Sebha extends StatefulWidget {
  const Sebha({super.key});

  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> {
  late LanguageProvider languageProvider;
  late ThemeProvider themeProvider;
  int counter = 0;
  double angle = 0;
  int index = 0;
  late List<String> azkar = [
    context.locale.sobhan,
    context.locale.elhamd,
    context.locale.akbar,
    context.locale.allah
  ];
  @override
  Widget build(BuildContext context) {
    languageProvider = Provider.of(context);
    themeProvider = Provider.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(flex: 1,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Image.asset(themeProvider.mainHeadSebha),
              Padding(
                padding: const EdgeInsets.only(top: 75.0),
                child:
                Transform.rotate(angle: angle,
                    child: GestureDetector(
                        onTap: () {
                          onTap();
                        },
                        child: Image.asset(themeProvider.mainBodySebha))),
              ),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(top: 27.0),
          child: Text(context.locale.glorfications,
              textAlign: TextAlign.center,
              style: Theme
                  .of(context)
                  .textTheme
                  .bodyLarge),
        ),

        Padding(
          padding: const EdgeInsets.only(top: 27.0),
          child: Center(
            child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: themeProvider.counterBackContainer,
                  borderRadius: BorderRadius.circular(30),),
              child: Text(("$counter"),
                  style: Theme
                      .of(context)
                      .textTheme
                      .bodyLarge),
          ),
        ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 27.0),
          child: Center(
            child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: themeProvider.azkarBackContainer),
                child: Text(azkar[index],
                    style: AppStyle.titlesStyle.copyWith(
                        color: themeProvider.azkarTitle))),
          ),
        ),
      ],
    );
  }

  onTap() {
    counter++;
    if (counter % 33 == 0) {
      counter++;
      counter = 0;
      index ++;
    }
    if (index == azkar.length) {
      index = 0;
    }
    angle += 360 / 4;
    setState(() {});
  }
}