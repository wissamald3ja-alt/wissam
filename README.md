# Masar Jordan

Tourist guide to the 12 governorates of Jordan in Arabic and English. The Android and iOS apps work offline. The web build needs a connection.

Each governorate shows how far it is from the user in a straight line. The position comes from the device. The app does not store it or send it anywhere. On the web, browsers only share it with `https` sites and `localhost`.

## Setup

Requires Flutter 3.50 or newer. Paste the project's publishable key into `lib/data/supabase_config.dart`.

```
flutter pub get
flutter run
```

Run the tests with `flutter test`.

## Content

Places are in `lib/data/governorates`, one file per governorate. After editing the `.arb` files in `lib/l10n`, run `flutter gen-l10n`.

Governorate names and positions come from the `governorates` table in Supabase, and hospitals and car rental offices from `medical_centers` and `car_rentals`. The app keeps the last download for offline use. The services in `lib/data/governorates` show until the first download, and afterwards where a table has no car rental office or no hospital for a governorate.

Bundled services use `Place.service`, which has phone numbers instead of a season and visit length. Where `approximate` is set, the maps button searches for the name instead of the coordinates. A category without an office in a governorate shows a map search.

To add a photo to a place, save it as `assets/photos/places/<place id>.jpg`, set `hasPhoto: true` on the place and add a credit in `lib/data/photo_credits.dart`.

## Credits

- Photos from Wikimedia Commons, listed in `lib/data/photo_credits.dart`
- Governorate borders by [Golbez](https://commons.wikimedia.org/wiki/File:Jordan_governorates_blank.png), from [geoBoundaries](https://www.geoboundaries.org), CC BY 2.5
- Locations of hospitals and car rental offices from [OpenStreetMap](https://www.openstreetmap.org/copyright), ODbL 1.0. Phone numbers of car rental offices from the [Land Transport Regulatory Commission](https://ltrc.gov.jo)
- Readex Pro font, SIL Open Font License 1.1
