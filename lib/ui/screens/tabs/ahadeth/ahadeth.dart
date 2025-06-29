import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/ui/model/hadeth.dart';
import 'package:islami_app/ui/utils/app_assets.dart';
import 'package:islami_app/ui/utils/app_colors.dart';
import 'package:islami_app/ui/utils/app_style.dart';
import 'package:islami_app/ui/utils/constants.dart';
import '../../ahadeth_detials/ahadeth_details.dart';

class Ahadeth extends StatefulWidget {
  const Ahadeth({super.key});

  @override
  State<Ahadeth> createState() => _AhadethState();
}

class _AhadethState extends State<Ahadeth> {
  List<Hadeth> hadethList = [];

  @override
  void initState() {
    super.initState();
    readHadethFile();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
            flex: 3,
            child: Image.asset(
                AppAssets.ahadethTabLogo
            )),
        SizedBox(
          height: 8,
        ),
        Divider(height: 3, thickness: 3, color: AppColors.primaryColor,),
        SizedBox(
          height: 6,
        ),
        Expanded(child: Text("الاحاديث", style: AppStyle.titlesStyle,
          textAlign: TextAlign.center,)),
        SizedBox(height: 6,),
        Divider(height: 3, thickness: 3, color: AppColors.primaryColor,),
        SizedBox(height: 6,),
        Expanded(flex: 7, child: buildAhadethList()),
      ],
    );
  }

  Future readHadethFile() async {
    String ahadethFileContent = await rootBundle.loadString(
        Constants.hadethFilePath);
    List<String> ahadethAsString = ahadethFileContent.split("#\r\n");
    for (int i = 0; i < ahadethAsString.length; i++) {
      String hadeth = ahadethAsString[i];
      List<String> hadethLines = hadeth.split("\n");
      String hadethName = hadethLines[0];
      hadethLines.removeAt(0);
      String hadethContent = hadethLines.join();
      hadethList.add(Hadeth(title: hadethName, content: hadethContent));
    }
    setState(() {});
  }

  Widget buildAhadethList() =>
      hadethList.isEmpty ?
      CircularProgressIndicator(color: AppColors.primaryColor,) :
      ListView.builder(
        itemCount: hadethList.length,
        itemBuilder: (context, index) =>
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, AhadethDetails.routeName,
                    arguments: hadethList[index]);
              },
              child: Row(
                children: [
                  Expanded(
                      child: Text(
                        hadethList[index].title,
                        textAlign: TextAlign.center,
                        style: AppStyle.titlesStyle,
                      )
                  ),
                ],
              ),
            ),
      );
}
