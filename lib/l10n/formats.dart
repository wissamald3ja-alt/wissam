import 'package:flutter/widgets.dart';

import '../models/models.dart';
import '../settings/settings_controller.dart';
import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  String get languageCode => Localizations.localeOf(this).languageCode;

  bool get isArabic => languageCode == 'ar';
}

extension RegionText on Region {
  String title(AppLocalizations l10n) => switch (this) {
    Region.north => l10n.regionNorth,
    Region.central => l10n.regionCentral,
    Region.south => l10n.regionSouth,
  };
}

extension CategoryText on PlaceCategory {
  String title(AppLocalizations l10n) => switch (this) {
    PlaceCategory.tourist => l10n.categoryTourist,
    PlaceCategory.entertainment => l10n.categoryEntertainment,
    PlaceCategory.nature => l10n.categoryNature,
    PlaceCategory.antiquities => l10n.categoryAntiquities,
    PlaceCategory.dams => l10n.categoryDams,
    PlaceCategory.culture => l10n.categoryCulture,
    PlaceCategory.medical => l10n.categoryMedical,
    PlaceCategory.carRental => l10n.categoryCarRental,
  };
}

String formatDistance(AppLocalizations l10n, int kilometres, DistanceUnit unit) => switch (unit) {
  DistanceUnit.kilometres => l10n.kilometres(kilometres),
  DistanceUnit.miles => l10n.miles((kilometres * 0.621371).round()),
};

/// The isolates keep the groups of digits in order in Arabic text.
String formatPhone(String number) => '\u2066$number\u2069';

extension VisitText on Place {
  /// Null for services.
  String? visit(BuildContext context) => switch ((minHours, maxHours)) {
    (final min?, final max?) => formatVisit(min, max, context.languageCode),
    _ => null,
  };
}

String formatVisit(double min, double max, String languageCode) =>
    languageCode == 'ar' ? _visitArabic(min, max) : _visitEnglish(min, max);

String _visitEnglish(double min, double max) {
  String number(double hours) => hours == hours.roundToDouble() ? '${hours.round()}' : '$hours';
  String full(double hours) {
    if (hours < 1) return '${(hours * 60).round()} minutes';
    return hours == 1 ? '1 hour' : '${number(hours)} hours';
  }

  if (min == max) return 'About ${full(min)}';
  if (max < 1) return '${(min * 60).round()} to ${full(max)}';
  if (min < 1) return '${full(min)} to ${full(max)}';
  return '${number(min)} to ${full(max)}';
}

String _visitArabic(double min, double max) {
  String full(double hours) {
    if (hours == 0.5) return 'نصف ساعة';
    if (hours < 1) return '${(hours * 60).round()} دقيقة';
    final whole = hours.floor();
    final half = hours > whole ? ' ونصف' : '';
    if (whole == 1) return 'ساعة$half';
    if (whole == 2) return 'ساعتين$half';
    return whole <= 10 ? '$whole ساعات$half' : '$whole ساعة$half';
  }

  return min == max ? 'نحو ${full(min)}' : 'من ${full(min)} إلى ${full(max)}';
}
