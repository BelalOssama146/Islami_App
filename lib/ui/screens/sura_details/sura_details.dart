import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../model/sura_details_args.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_style.dart';
import '../../widets/app_scaffold.dart';

class SuraDetails extends StatefulWidget {
  static const String routeName = "sura_details";
   const SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  late SuraDetailsArgs args;
  String fileContent = "";

  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)!.settings.arguments as SuraDetailsArgs;
    if(fileContent.isEmpty){
    readFile();}
    return AppScaffold(
      appBarTitle: "islami",
      body:fileContent.isEmpty?
      buildLoading():
      buildSuraContent()
    );
  }
  Center buildLoading(){
    return const Center(
        child: CircularProgressIndicator(
          color: AppColors.primaryColor,
        ));
  }
  Widget buildSuraContent() {
    return Center(
      child: Container(
        height: MediaQuery.of(context).size.height*.7,
        width: MediaQuery.of(context).size.width*0.7,
        margin: EdgeInsets.all(8),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.white70,
        ),

        child: Column(
          children: [
            Center(child: Text(args.suraName,
                  style: AppStyle.titlesStyle.copyWith(fontSize: 22),),),
            Text("--------------",textAlign: TextAlign.center,style:TextStyle(color:AppColors.primaryColor,fontWeight: FontWeight.bold) ),
            SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                    child: Text(fileContent,
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                      style: AppStyle.titlesStyle.copyWith(fontSize: 16),),
                  ),
            ),
          ],
        ),
      ),
    );
  }


  Future readFile() async{
    fileContent = await rootBundle.loadString("assets/files/quran/${args.fileName}");
    List<String> fileLines = fileContent.split("\n");
    fileLines = fileLines.where((line) => line.trim().isNotEmpty).toList();
    for(int i = 0 ; i < fileLines.length;i++){
      fileLines[i] += "(${i + 1})";
    }
    fileContent = fileLines.join();
    setState(() {});
  }
}

