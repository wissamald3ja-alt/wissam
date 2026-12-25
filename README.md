# Masar Jordan

Tourist guide to the 12 governorates of Jordan in Arabic and English. All content is bundled, so the Android and iOS apps work offline. The web build needs a connection.

## Setup

Requires Flutter 3.50 or newer.

```
flutter pub get
flutter run
```

Run the tests with `flutter test`.

## Content

Places are in `lib/data/governorates`, one file per governorate. After editing the `.arb` files in `lib/l10n`, run `flutter gen-l10n`.

To add a photo to a place, save it as `assets/photos/places/<place id>.jpg`, set `hasPhoto: true` on the place and add a credit in `lib/data/photo_credits.dart`.

## Credits

- Photos from Wikimedia Commons, listed in `lib/data/photo_credits.dart`
- Governorate borders by [Golbez](https://commons.wikimedia.org/wiki/File:Jordan_governorates_blank.png), from [geoBoundaries](https://www.geoboundaries.org), CC BY 2.5
- Readex Pro font, SIL Open Font License 1.1
