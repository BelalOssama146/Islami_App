import 'package:flutter/material.dart';
import 'package:islami_app/ui/screens/ahadeth_detials/ahadeth_details.dart';
import 'package:islami_app/ui/screens/home/home.dart';
import 'package:islami_app/ui/screens/splash/splash.dart';
import 'package:islami_app/ui/screens/sura_details/sura_details.dart';
import 'package:islami_app/ui/screens/tabs/settings/settings.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('en'), // English
        Locale('ar'),
      ],
      locale: Locale("ar"),
      debugShowCheckedModeBanner: false,
      routes: {
        Splash.routeName : (_) => const Splash(),
        Home.routeName : (_) => const Home(),
        SuraDetails.routeName: (_) => SuraDetails(),
        AhadethDetails.routeName: (_) => AhadethDetails(),
        Settings.routeName: (_) => Settings(),
      },
      initialRoute: Splash.routeName,
    );
  }
}