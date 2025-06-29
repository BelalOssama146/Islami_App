import 'package:flutter/material.dart';
import 'package:islami_app/l10n/app_localizations.dart';
import 'package:islami_app/ui/utils/app_colors.dart';
import 'package:islami_app/ui/utils/app_style.dart';

class Settings extends StatefulWidget {
  static const String routeName = "settings";

  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  String selectedLanguage = "en";
  bool isDarkThemeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.language,
            style: AppStyle.titlesStyle,
          ),
          buildLanguageButton(),
          SizedBox(height: 20),
          buildThemeSwitch(),
        ],
      ),
    );
  }

  Widget buildLanguageButton() => DropdownButton(
    value: selectedLanguage,
    isExpanded: true,
    onChanged: (value) {
      selectedLanguage = value ?? selectedLanguage;
      setState(() {});
    },
    items: [
      DropdownMenuItem(value: "en", child: Text("English")),
      DropdownMenuItem(value: "ar", child: Text("العربية")),
    ],
  );

  buildThemeSwitch() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(AppLocalizations.of(context)!.theme, style: AppStyle.titlesStyle),
      Switch(
        activeColor: AppColors.primaryColor,
        value: isDarkThemeEnabled,
        onChanged: (value) {
          isDarkThemeEnabled = value;
          setState(() {});
        },
      ),
    ],
  );
}
