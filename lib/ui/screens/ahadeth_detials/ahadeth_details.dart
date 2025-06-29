import 'package:flutter/material.dart';
import 'package:islami_app/ui/model/hadeth.dart';
import 'package:islami_app/ui/utils/app_colors.dart';
import 'package:islami_app/ui/utils/app_style.dart';
import 'package:islami_app/ui/widets/app_scaffold.dart';

class AhadethDetails extends StatefulWidget {
  static const String routeName = "ahadeth_details";

  const AhadethDetails({super.key});

  @override
  State<AhadethDetails> createState() => _AhadethDetailsState();
}

class _AhadethDetailsState extends State<AhadethDetails> {
  @override
  Widget build(BuildContext context) {
    Hadeth hadeth = ModalRoute.of(context)!.settings.arguments as Hadeth;
    return AppScaffold(
      appBarTitle: hadeth.title,
      body: buildAhadethContent(hadeth.content),
    );
  }

  Widget buildAhadethContent(String content) {
    return Center(
      child: Container(
        height: MediaQuery.of(context).size.height * .8,
        width: MediaQuery.of(context).size.width * .8,
        margin: EdgeInsets.all(8),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: SingleChildScrollView(
          child: Text(
            content,
            textAlign: TextAlign.center,
            style: AppStyle.titlesStyle.copyWith(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
