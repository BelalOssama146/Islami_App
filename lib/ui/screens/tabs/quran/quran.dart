import 'package:flutter/material.dart';
import '../../../model/sura_details_args.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_style.dart';
import '../../../utils/constants.dart';
import '../../sura_details/sura_details.dart';

class Quran extends StatelessWidget {
  const Quran({super.key});

  @override
  Widget build(BuildContext context) {
    //I'm finished quran
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(flex: 3,child: Image.asset(AppAssets.quranTabLogo,)),
        SizedBox(height: 8,),
        Expanded(flex: 7,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                children: [
                  Divider(height: 3, thickness: 3,color: AppColors.primaryColor,),
                  SizedBox(height: 8,),
                  Row(
                    children: [
                      Expanded(child: Text("Names",style: AppStyle.titlesStyle,textAlign: TextAlign.center,)),
                      Expanded(child: Text("Verses", style: AppStyle.titlesStyle,textAlign: TextAlign.center,)),
                    ],
                  ),
                  SizedBox(height: 5,),
                  Divider(height: 3,thickness: 3,color: AppColors.primaryColor,),
                  Expanded(child: buildSurasList()),
                ],
              ),
              VerticalDivider(thickness: 3,width: 3,color: AppColors.primaryColor,),
            ],
          ),
        ),
      ],
    );
    }

  }
  Widget buildSurasList() =>  ListView.builder(
      itemCount: Constants.suraNames.length,
      itemBuilder: (context, index) => InkWell(
        onTap: (){
          Navigator.pushNamed(context, SuraDetails.routeName,
          arguments: SuraDetailsArgs(suraName: Constants.suraNames[index],
          fileName: "${index + 1}.txt"));
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
          Expanded(child: Text(Constants.suraNames[index],
            textAlign: TextAlign.center,
            style: AppStyle.titlesStyle,),),

          Expanded(child: Text(Constants.versesNumber[index].toString(),
            textAlign: TextAlign.center,
            style: AppStyle.titlesStyle,)),
        ],
            ),
      ),
    );


