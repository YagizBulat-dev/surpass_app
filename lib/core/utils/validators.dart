import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

class Validators {
  static String? email(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return AppLocalizations.of(context)!.emailRequired;
    }
    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(value)) {
      return AppLocalizations.of(context)!.enterValidEmail;
    }
    return null;
  }

  static String? password(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return AppLocalizations.of(context)!.passwordRequired;
    }
    if (value.length < 8) {
      return AppLocalizations.of(context)!.passwordMin8;
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return AppLocalizations.of(context)!.mustContainUpper;
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return AppLocalizations.of(context)!.mustContainLower;
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return AppLocalizations.of(context)!.mustContainNumber;
    }
    return null;
  }

  static String? confirmPassword(BuildContext context, String? value, String password) {
    if (value == null || value.isEmpty) {
      return AppLocalizations.of(context)!.confirmYourPassword;
    }
    if (value != password) {
      return AppLocalizations.of(context)!.passwordsNoMatch;
    }
    return null;
  }

  static String? requiredField(BuildContext context, String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return AppLocalizations.of(context)!.fieldNameRequired(fieldName);
    }
    return null;
  }

  static String? numberRange(BuildContext context, String? value, String field, num min, num max) {
    final numValue = num.tryParse(value ?? '');
    if (numValue == null) {
      return AppLocalizations.of(context)!.enterValidField(field);
    }
    if (numValue < min || numValue > max) {
      return AppLocalizations.of(context)!.fieldBetween(field, min.toInt(), max.toInt());
    }
    return null;
  }

  static String? username(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return AppLocalizations.of(context)!.usernameRequired;
    }
    if (value.length < 3) {
      return AppLocalizations.of(context)!.usernameMin3;
    }
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(value)) {
      return AppLocalizations.of(context)!.usernameInvalid;
    }
    return null;
  }
}
