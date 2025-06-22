import 'package:flutter/material.dart';
import '../../utils/app_assets.dart';
import '../../utils/app_colors.dart';
import '../../widets/app_scaffold.dart';
import '../tabs/ahadeth/ahadeth.dart';
import '../tabs/quran/quran.dart';
import '../tabs/radio/radio.dart';
import '../tabs/sebha/sebha.dart';


class Home extends StatefulWidget {
  static const String routeName = "home";
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedTabIndex =0;
  List<Widget> tabs = [Quran(),Ahadeth(),Sebha(),AppRadio()];
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBarTitle: "islami",
      body: tabs[selectedTabIndex],
      bottomNavigationBar: Theme(
        data: ThemeData(canvasColor: AppColors.primaryColor),
        child: BottomNavigationBar(
          backgroundColor:AppColors.primaryColor ,
          onTap: (index){
            selectedTabIndex = index;
            setState(() {});
          },
          currentIndex: selectedTabIndex,
          selectedIconTheme: IconThemeData(size: 60),
          unselectedIconTheme: IconThemeData(size: 50),
          selectedItemColor:AppColors.aceentColor ,
          unselectedItemColor: AppColors.white,
          selectedFontSize: 24,
          unselectedFontSize: 20,
          showSelectedLabels: true,
          items:const [
            BottomNavigationBarItem(icon: ImageIcon(AssetImage(AppAssets.icQuran)),label: "Quran"),
            BottomNavigationBarItem(icon: ImageIcon(AssetImage(AppAssets.icAhadeth)),label: "Ahadeth"),
            BottomNavigationBarItem(icon: ImageIcon(AssetImage(AppAssets.icSebha)),label: "Sebha"),
            BottomNavigationBarItem(icon: ImageIcon(AssetImage(AppAssets.icRadio)),label: "Radio"),
          ],


        ),
      ),
    );
  }
}
