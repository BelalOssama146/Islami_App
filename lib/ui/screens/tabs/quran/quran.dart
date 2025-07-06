import 'package:flutter/material.dart';
import 'package:islami_app/ui/providers/theme_provider.dart';
import 'package:islami_app/ui/utils/extensions/build_context_extension.dart';
import 'package:provider/provider.dart';
import '../../../model/sura_details_args.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/constants.dart';
import '../../sura_details/sura_details.dart';

class Quran extends StatefulWidget {
  const Quran({super.key});

  @override
  State<Quran> createState() => _QuranState();
}

class _QuranState extends State<Quran> {
  late ThemeProvider themeProvider;
  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of(context);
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
                children: [vider(),
                  SiSizedBox(height: 8,),
                  Row(
                    children: [anded(
                        child: Text(
                          context.locale.names,
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          context.locale.verses,
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ]],
                  ),
                  SizedBox(height: 5,),
                  Divider(),
                  Expanded(child: buildSurasList()),
                ],
              ),
              VerticalDivider(thickness: 3, color: themeProvider.vertDivider,),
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
            style: Theme
                .of(context)
                .textTheme
                .bodyLarge,),),

          Expanded(child: Text(Constants.versesNumber[index].toString(),
            textAlign: TextAlign.center,
            style: Theme
                .of(context)
                .textTheme
                .bodyLarge,)),
        ],
            ),
      ),
    );


