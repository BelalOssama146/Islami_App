import 'package:flutter/material.dart';
import 'package:islami_app/l10n/app_localizations.dart';
import 'package:islami_app/ui/screens/tabs/settings/settings.dart';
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
  int selectedTabIndex = 3;
  List<Widget> tabs = [Quran(), Ahadeth(), Sebha(), AppRadio(), Settings()];
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBarTitle: AppLocalizations.of(context)!.islami,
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
          selectedIconTheme: IconThemeData(size: 30),
          unselectedIconTheme: IconThemeData(size: 25),
          selectedItemColor:AppColors.aceentColor ,
          unselectedItemColor: AppColors.white,
          selectedFontSize: 14,
          unselectedFontSize: 12,
          showSelectedLabels: true,
          items: [
            BottomNavigationBarItem(
                icon: ImageIcon(AssetImage(AppAssets.icQuran)),
                label: AppLocalizations.of(context)!.quran),
            BottomNavigationBarItem(
                icon: ImageIcon(AssetImage(AppAssets.icAhadeth)),
                label: AppLocalizations.of(context)!.ahadeth),
            BottomNavigationBarItem(
                icon: ImageIcon(AssetImage(AppAssets.icSebha)),
                label: AppLocalizations.of(context)!.sebha),
            BottomNavigationBarItem(
                icon: ImageIcon(AssetImage(AppAssets.icRadio)),
                label: AppLocalizations.of(context)!.radio),
            BottomNavigationBarItem(icon: Icon(Icons.settings),
                label: AppLocalizations.of(context)!.settings),
          ],


        ),
      ),
    );
  }
}
