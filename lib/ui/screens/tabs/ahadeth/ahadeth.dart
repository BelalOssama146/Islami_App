import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/ui/model/hadeth.dart';
import 'package:islami_app/ui/providers/theme_provider.dart';
import 'package:islami_app/ui/utils/app_assets.dart';
import 'package:islami_app/ui/utils/app_colors.dart';
import 'package:islami_app/ui/utils/constants.dart';
import 'package:islami_app/ui/utils/extensions/build_context_extension.dart';
import 'package:provider/provider.dart';
import '../../ahadeth_detials/ahadeth_details.dart';

class Ahadeth extends StatefulWidget {
  const Ahadeth({super.key});

  @override
  State<Ahadeth> createState() => _AhadethState();
}

class _AhadethState extends State<Ahadeth> {
  late ThemeProvider themeProvider;
  List<Hadeth> hadethList = [];

  @override
  void initState() {
    super.initState();
    readHadethFile();
  }
  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of(context);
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
        Divider(thickness: 3, color: themeProvider.vertDivider,),
        SizedBox(
          height: 20,
        ),
        Expanded(child: Text(context.locale.ahadeth, style: Theme
            .of(context)
            .textTheme
            .bodyLarge,
          textAlign: TextAlign.center,)),
        Divider(thickness: 3, color: themeProvider.vertDivider,),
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
                        style: Theme
                            .of(context)
                            .textTheme
                            .bodyLarge,
                      )
                  ),
                ],
              ),
            ),
      );
}
