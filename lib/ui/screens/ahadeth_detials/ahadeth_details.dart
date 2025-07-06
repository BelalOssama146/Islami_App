import 'package:flutter/material.dart';
import 'package:islami_app/ui/model/hadeth.dart';
import 'package:islami_app/ui/providers/theme_provider.dart';
import 'package:islami_app/ui/utils/extensions/build_context_extension.dart';
import 'package:islami_app/ui/widets/app_scaffold.dart';
import 'package:provider/provider.dart';

class AhadethDetails extends StatefulWidget {
  static const String routeName = "ahadeth_details";

  const AhadethDetails({super.key});

  @override
  State<AhadethDetails> createState() => _AhadethDetailsState();
}

class _AhadethDetailsState extends State<AhadethDetails> {
  late ThemeProvider themeProvider;
  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of(context);
    Hadeth hadeth = ModalRoute.of(context)!.settings.arguments as Hadeth;
    return AppScaffold(
      appBarTitle: context.locale.islami,
      body: buildAhadethContent(hadeth.content),
    );
  }

  Widget buildAhadethContent(String content) {
    Hadeth hadeth = ModalRoute
        .of(context)!
        .settings
        .arguments as Hadeth;
    themeProvider = Provider.of(context);
    return Column(
      children: [
        Center(
          child: Container(
              height: MediaQuery
                  .of(context)
                  .size
                  .height * .8,
              width: MediaQuery
                  .of(context)
                  .size
                  .width * .8,
              margin: EdgeInsets.all(8),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: themeProvider.backContent,
                borderRadius: BorderRadius.circular(25),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text(hadeth.title,
                      textAlign: TextAlign.center,
                      style: Theme
                          .of(context)
                          .textTheme
                          .bodyLarge,
                    ),
                    Text(
                      content,
                      textAlign: TextAlign.center,
                      style: themeProvider.titlesContentStyle,
                    ),
                  ],
                ),
              )

          ),
        ),
      ],
    );
  }
}
