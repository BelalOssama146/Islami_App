import 'package:flutter/material.dart';
import 'package:islami_app/ui/providers/theme_provider.dart';
import 'package:islami_app/ui/screens/tabs/settings/settings.dart';
import 'package:islami_app/ui/utils/extensions/build_context_extension.dart';
import 'package:provider/provider.dart';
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
  late ThemeProvider themeProvider;
  int selectedTabIndex = 0;
  List<Widget> tabs = [Quran(), Ahadeth(), Sebha(), AppRadio(), Settings()];
  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of(context);
    return AppScaffold(
      appBarTitle: context.locale.islami,
      body: tabs[selectedTabIndex],
      bottomNavigationBar: buildBottomNavigation(),
    );
  }

  Theme buildBottomNavigation() {
    return Theme(
      data: Theme.of(context).copyWith(
          canvasColor: themeProvider.primaryNavigationBar),
      child: BottomNavigationBar(
        backgroundColor: AppColors.primaryColor,
        onTap: (index) {
          selectedTabIndex = index;
          setState(() {});
        },
        currentIndex: selectedTabIndex,
        selectedIconTheme: IconThemeData(size: 30),
        unselectedIconTheme: IconThemeData(size: 25),
        selectedFontSize: 14,
        unselectedFontSize: 12,
        items: [
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(AppAssets.icQuran)),
              label: context.locale.quran),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(AppAssets.icAhadeth)),
              label: context.locale.ahadeth),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(AppAssets.icSebha)),
              label: context.locale.sebha),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(AppAssets.icRadio)),
              label: context.locale.radio),
          BottomNavigationBarItem(icon: Icon(Icons.settings),
              label: context.locale.settings),
        ],


      ),
    );
  }
}
