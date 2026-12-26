import '../models/models.dart';
import 'governorates/ajloun.dart';
import 'governorates/amman.dart';
import 'governorates/aqaba.dart';
import 'governorates/balqa.dart';
import 'governorates/irbid.dart';
import 'governorates/jerash.dart';
import 'governorates/karak.dart';
import 'governorates/maan.dart';
import 'governorates/madaba.dart';
import 'governorates/mafraq.dart';
import 'governorates/tafilah.dart';
import 'governorates/zarqa.dart';

const governorates = <Governorate>[
  irbid,
  ajloun,
  jerash,
  mafraq,
  amman,
  zarqa,
  balqa,
  madaba,
  karak,
  tafilah,
  maan,
  aqaba,
];

typedef PlaceEntry = (Place, Governorate);

final bundledPlaces = PlaceIndex(governorates);

/// Finds places by id and by name.
class PlaceIndex {
  PlaceIndex(List<Governorate> governorates)
    : _byId = {
        for (final governorate in governorates)
          for (final place in governorate.places) place.id: (place, governorate),
      };

  final Map<String, PlaceEntry> _byId;

  late final _texts = [
    for (final entry in _byId.values)
      (
        entry: entry,
        names: [
          ..._normalised(entry.$1.name),
          // The database may use another name for a bundled place.
          if (bundledPlaces.find(entry.$1.id) case (final bundled, _)?)
            ..._normalised(bundled.name),
        ],
        other: [..._normalised(entry.$1.summary), ..._normalised(entry.$2.name)],
      ),
  ];

  static List<String> _normalised(LocalText text) => [normalise(text.en), normalise(text.ar)];

  /// Null if the place was removed from the app after it was saved.
  PlaceEntry? find(String id) => _byId[id];

  /// Best matches first.
  List<PlaceEntry> search(String query) {
    var wanted = normalise(query).replaceFirst(RegExp(r'^محافظه | governorate$'), '');
    if (wanted == 'العاصمه' || wanted == 'العاصمه عمان') wanted = 'عمان';
    if (wanted.isEmpty) return const [];
    final words = wanted.split(' ');
    bool haveAll(List<String> texts) =>
        words.every((word) => texts.any((text) => text.contains(word)));
    final ranked = [for (var i = 0; i < 7; i++) <PlaceEntry>[]];
    for (final (:entry, :names, :other) in _texts) {
      final rank = [
        names.contains(wanted),
        names.any((name) => ' $name '.contains(' $wanted ')),
        names.any((name) => name.startsWith(wanted)),
        names.any((name) => name.contains(wanted)),
        haveAll(names),
        other.any((text) => text.contains(wanted)),
        haveAll([...names, ...other]),
      ].indexOf(true);
      if (rank >= 0) ranked[rank].add(entry);
    }
    return ranked.expand((entries) => entries).toList();
  }
}

/// Other English spellings of names used in the app.
const _spellings = {
  'ajlun': 'ajloun',
  'center': 'centre',
  'kerak': 'karak',
  'qays': 'qais',
  'shawbak': 'shobak',
  'tafilah': 'tafila',
  'theater': 'theatre',
  'um ': 'umm ',
};

const _article = '[ae](?:l|s|sh|n|r|d|dh|t|z)';

/// Drops case, punctuation and diacritics, and merges letters and spellings
/// that people type in more than one way.
String normalise(String text) {
  var result = text
      .toLowerCase()
      .replaceAll('é', 'e')
      // Diacritics, tatweel and the invisible direction marks in pasted text.
      .replaceAll(
        RegExp('[\u0300-\u036F\u064B-\u0655\u0670\u0640\u200B-\u200F\u202A-\u202E\u2066-\u2069]'),
        '',
      )
      .replaceAll(RegExp('[أإآٱ]'), 'ا')
      .replaceAll('ى', 'ي')
      .replaceAll('ة', 'ه')
      .replaceAll('ؤ', 'و')
      .replaceAll('ئ', 'ي')
      .replaceAll(RegExp("['‘’ʿʾ`]"), '')
      .replaceAll(RegExp(r'[-–،,.()؟?«»"“”]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim()
      // عبدالله and عبد الله.
      .replaceAllMapped(RegExp('(^| )عبد (?=ا)'), (match) => '${match[1]}عبد')
      // Final hamza, only in long words: البتراء and بتراء but not ماء.
      .replaceAllMapped(RegExp(r'((?!ال)\S{4}|\S{5})ء(?!\S)'), (match) => match[1]!)
      // As-Salt, Umm el-Jimal.
      .replaceAllMapped(RegExp('(^| )$_article (?=\\S)| $_article\$'), (match) => match[1] ?? '');
  for (final MapEntry(:key, :value) in _spellings.entries) {
    result = result.replaceAll(RegExp('\\b$key'), value);
  }
  return result;
}
