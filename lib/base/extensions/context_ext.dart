import 'package:flutter/widgets.dart';

import '../../l10n/l10n.dart';

export '../../../../l10n/l10n.dart';

extension LocalizationsExt on BuildContext {
  AppLocalizations get localizations => AppLocalizations.of(this)!;
}
