// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'مسار الأردن';

  @override
  String get welcomeTitle => 'أهلًا بك في الأردن';

  @override
  String get searchHint => 'ابحث عن مكان';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة',
      many: '$count نتيجة',
      few: '$count نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
    );
    return '$_temp0';
  }

  @override
  String searchEmpty(String query) {
    return 'لا نتائج عن «$query»';
  }

  @override
  String get regionNorth => 'الشمال';

  @override
  String get regionCentral => 'الوسط';

  @override
  String get regionSouth => 'الجنوب';

  @override
  String placeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكان',
      many: '$count مكانًا',
      few: '$count أماكن',
      two: 'مكانان',
      one: 'مكان واحد',
    );
    return '$_temp0';
  }

  @override
  String get saved => 'محفوظ';

  @override
  String get savedPlaces => 'الأماكن المحفوظة';

  @override
  String get categoryTourist => 'مواقع سياحية';

  @override
  String get categoryEntertainment => 'أماكن ترفيهية';

  @override
  String get categoryNature => 'أماكن طبيعية';

  @override
  String get categoryAntiquities => 'آثار تاريخية';

  @override
  String get categoryDams => 'سدود';

  @override
  String get categoryCulture => 'ثقافة وتراث';

  @override
  String get categoryMedical => 'مراكز طبية';

  @override
  String get categoryCarRental => 'تأجير سيارات';

  @override
  String placeSubtitle(String governorate, String category) {
    return '$governorate، $category';
  }

  @override
  String exploreGovernorate(String name) {
    return 'ماذا تزور في $name';
  }

  @override
  String get fromYou => 'المسافة من موقعك (خط مستقيم)';

  @override
  String get locating => 'جارٍ تحديد موقعك…';

  @override
  String get showDistance => 'اعرض المسافة';

  @override
  String get locationDenied => 'اسمح للتطبيق باستخدام موقعك لترى المسافة.';

  @override
  String get locationBlocked =>
      'الوصول إلى موقعك ممنوع. اسمح به من إعدادات المتصفح أو الجهاز.';

  @override
  String get locationOff => 'خدمة الموقع مغلقة. شغّلها ثم حاول من جديد.';

  @override
  String get locationFailed => 'تعذّر تحديد موقعك. حاول من جديد.';

  @override
  String get bestTime => 'أفضل وقت';

  @override
  String get address => 'العنوان';

  @override
  String get openingHours => 'أوقات الدوام';

  @override
  String get visitLength => 'مدة الزيارة';

  @override
  String kilometres(int value) {
    return '$value كم';
  }

  @override
  String miles(int value) {
    return '$value ميل';
  }

  @override
  String get tip => 'نصيحة';

  @override
  String get whereItIs => 'الموقع';

  @override
  String mapLabel(String name) {
    return 'خريطة الأردن وعليها $name';
  }

  @override
  String get approximateLocation => 'تشير العلامة إلى المنطقة، لا إلى المدخل.';

  @override
  String get openInMaps => 'افتح في الخرائط';

  @override
  String get searchInMaps => 'ابحث في الخرائط';

  @override
  String serviceSearch(String category, String governorate) {
    return '$category في $governorate، الأردن';
  }

  @override
  String noServices(String governorate) {
    return 'لا أماكن مسجّلة هنا في $governorate بعد. ابحث في الخرائط عن الأقرب إليك.';
  }

  @override
  String callNumber(String number) {
    return 'اتصل بالرقم $number';
  }

  @override
  String get showArabicName => 'اعرض الاسم بخط كبير';

  @override
  String get showArabicNameHint => 'اعرض هذه الشاشة على السائق.';

  @override
  String get savePlace => 'احفظ المكان';

  @override
  String get unsavePlace => 'أزل من الأماكن المحفوظة';

  @override
  String get close => 'إغلاق';

  @override
  String get cancel => 'إلغاء';

  @override
  String get undo => 'تراجع';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get theme => 'المظهر';

  @override
  String get themeSystem => 'حسب الجهاز';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get textSize => 'حجم النص';

  @override
  String get reduceMotion => 'تقليل الحركة';

  @override
  String get sectionDisplay => 'اللغة والعرض';

  @override
  String get sectionTravel => 'التنقل';

  @override
  String get distanceUnit => 'المسافات';

  @override
  String get unitKilometres => 'كيلومتر';

  @override
  String get unitMiles => 'ميل';

  @override
  String get mapApp => 'تطبيق الخرائط';

  @override
  String get mapGoogle => 'خرائط Google';

  @override
  String get mapApple => 'خرائط Apple';

  @override
  String get mapWaze => 'Waze';

  @override
  String emergency(String number) {
    return 'الطوارئ: $number';
  }

  @override
  String get emergencyNote => 'الشرطة والإسعاف والدفاع المدني';

  @override
  String get sectionData => 'بياناتك';

  @override
  String savedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكان',
      many: '$count مكانًا',
      few: '$count أماكن',
      two: 'مكانان',
      one: 'مكان واحد',
      zero: 'لم تحفظ أي مكان بعد',
    );
    return '$_temp0';
  }

  @override
  String get removeSaved => 'إزالة كل الأماكن المحفوظة';

  @override
  String get savedRemoved => 'أُزيلت الأماكن المحفوظة';

  @override
  String get resetSettings => 'إعادة ضبط الإعدادات';

  @override
  String get resetQuestion => 'إعادة ضبط الإعدادات؟';

  @override
  String get resetBody => 'تبقى اللغة والأماكن المحفوظة كما هي.';

  @override
  String get settingsReset => 'أُعيد ضبط الإعدادات';

  @override
  String get sectionAbout => 'عن التطبيق';

  @override
  String photoBy(String author, String license) {
    return 'تصوير: ⁨$author⁩، ⁨$license⁩';
  }

  @override
  String get photoCredits => 'حقوق الصور والخريطة';

  @override
  String get photoCreditsNote =>
      'الصور المذكورة هنا من ويكيميديا كومنز، وقد قُصّت وغُيّر حجمها لهذا التطبيق.';

  @override
  String get mapCredit => 'حدود المحافظات';

  @override
  String get servicesCredit => 'مواقع المستشفيات ومكاتب التأجير';

  @override
  String get licences => 'تراخيص البرمجيات مفتوحة المصدر';

  @override
  String version(String number) {
    return 'الإصدار $number';
  }

  @override
  String get travelNote => 'اسأل محليًا قبل الانطلاق، وابتعد عن الأودية عند توقع المطر.';

  @override
  String get couldNotOpenMaps => 'تعذّر فتح تطبيق الخرائط.';

  @override
  String couldNotOpenDialler(String number) {
    return 'لا يمكن الاتصال من هذا الجهاز. اطلب $number من أي هاتف.';
  }

  @override
  String get couldNotOpenLink => 'تعذّر فتح الرابط.';
}
