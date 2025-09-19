import 'package:flutter/material.dart';
import 'package:islami_app/ui/providers/language_provider.dart';
import 'package:islami_app/ui/providers/theme_provider.dart';
import 'package:islami_app/ui/utils/app_colors.dart';
import 'package:islami_app/ui/utils/extensions/build_context_extension.dart';
import 'package:provider/provider.dart';

class Settings extends StatefulWidget {
  static const String routeName = "settings";
  const Settings({super.key});
  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  late LanguageProvider languageProvider;
  late ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    languageProvider = Provider.of(context);
    themeProvider = Provider.of(context);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.locale.language,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          buildLanguageButton(),
          SizedBox(height: 20),
          buildThemeSwitch(),
        ],
      ),
    );
  }
  Widget buildLanguageButton() => DropdownButton(
    value: languageProvider.selectedLanguage,
    items: [
      DropdownMenuItem<String>(
        value: "en",
        child: Text("English", style: Theme.of(context).textTheme.bodyLarge),
      ),
      DropdownMenuItem<String>(
        value: "ar",
        child: Text("العربية", style: Theme.of(context).textTheme.bodyLarge),
      ),
    ],
    isExpanded: true,
    onChanged: (newLanguage) {
      languageProvider.appLanguage =
          newLanguage ?? languageProvider.selectedLanguage;
      setState(() {});
    },
  );

  buildThemeSwitch() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(context.locale.theme, style: Theme.of(context).textTheme.labelLarge),
      Switch(
        activeColor: AppColors.primaryColor,
        value: themeProvider.isDarkThemeEnabled,
        onChanged: (value) {
          themeProvider.newTheme(value ? ThemeMode.dark : ThemeMode.light);
        },
      ),
    ],
  );
}
