import 'package:movies/l10n/app_localizations.dart';

class AppValidators {
  static String? name(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.nameRequired;
    }
    return null;
  }

  static String? phone(String? value, AppLocalizations l10n) {
    final phone = value?.trim() ?? '';

    if (phone.isEmpty) {
      return l10n.phoneRequired;
    }
    if (!RegExp(r'^01[0125][0-9]{8}$').hasMatch(phone)) {
      return l10n.phoneInvalid;
    }
    return null;
  }
}