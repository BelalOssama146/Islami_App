import 'package:flutter/material.dart';
import 'package:islami_app/l10n/app_localizations.dart';

extension BuildContextExtension on BuildContext {
  AppLocalizations get locale {
    return AppLocalizations.of(this)!;
  }
}
