import 'package:flutter/material.dart';
import 'package:islami_app/ui/utils/app_assets.dart';
import 'package:islami_app/ui/utils/app_colors.dart';
import 'package:islami_app/ui/utils/app_style.dart';

class Sebha extends StatefulWidget {
  const Sebha({super.key});

  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> {
  int counter = 0;
  double angle = 0;
  int index = 0;
  List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "الله اكبر",
    "لا اله الا الله"
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Image.asset(AppAssets.headSebhaLogo),
            Padding(
              padding: const EdgeInsets.only(top: 75.0),
              child:
              Transform.rotate(angle: angle,
                  child: GestureDetector(
                      onTap: () {
                        onTap();
                      },
                      child: Image.asset(AppAssets.bodySebhaLogo))),
            ),
          ],
        ),

        Padding(
          padding: const EdgeInsets.only(top: 27.0),
          child: Text("عدد التسبيحات ", textAlign: TextAlign.center,
            style: AppStyle.titlesStyle.copyWith(fontSize: 18),),
        ),

        Padding(
          padding: const EdgeInsets.only(top: 27.0),
          child: Center(
            child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: AppColors.primaryColor),
                child: Text("$counter")),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(top: 27.0),
          child: Center(
            child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: AppColors.primaryColor),
                child: Text("${azkar[index]}")),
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