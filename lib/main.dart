import 'package:flutter/material.dart';
import 'package:islami_app/ui/providers/language_provider.dart';
import 'package:islami_app/ui/providers/theme_provider.dart';
import 'package:islami_app/ui/screens/ahadeth_detials/ahadeth_details.dart';
import 'package:islami_app/ui/screens/home/home.dart';
import 'package:islami_app/ui/screens/splash/splash.dart';
import 'package:islami_app/ui/screens/sura_details/sura_details.dart';
import 'package:islami_app/ui/screens/tabs/settings/settings.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:islami_app/ui/utils/app_theme.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) =>
    ThemeProvider()
      ..getTheme(),
    child: ChangeNotifierProvider(
        create: (context) => LanguageProvider(),
        child: const MyApp()),
  ));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    LanguageProvider languageProvider = Provider.of(context);
    ThemeProvider themeProvider = Provider.of(context)
      ..getTheme();
    return MaterialApp(
      theme: AppTheme.lightMode,
      darkTheme: AppTheme.darkMode,
      themeMode: themeProvider.currentTheme,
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
      locale: Locale(languageProvider.selectedLanguage),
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