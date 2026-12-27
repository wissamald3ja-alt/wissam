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

Governorate names and positions, places, hospitals and car rental offices come from the `governorates`, `places`, `medical_centers` and `car_rentals` tables in Supabase. The app keeps the last download for offline use, but not the photos. What is in `lib/data/governorates` shows until the first download.

`lib/data/place_ids.dart` lists the rows of `places` that the app already had. These keep their photo, tip, coordinates and English texts from `lib/data/governorates`, and disappear if their row is deleted or has `is_active` off. Bundled places that are not in the list always show. Bundled services show where a table has no car rental office or no hospital for a governorate.

A governorate shows at most five places of a category (`maxPerCategory` in `lib/data/database.dart`). Places from the database come first, and bundled ones fill what is left. Among medical centres, hospitals come first. To hide a place, set `is_active` to `false`.

Bundled services use `Place.service`, which has phone numbers instead of a season and visit length. Where `approximate` is set, the maps button searches for the name instead of the coordinates. A category without an office in a governorate shows a map search.

To add a photo to a place in the database, upload it to the `place-photos` bucket in Supabase Storage as `<place_id>.jpg` and add its public link to the `place_images` table. If it needs a credit, add that to `lib/data/stored_photos.dart`. The app shows the photo with `is_primary`, or else the first by `display_order`. Without a connection it shows the bundled photo of the place, if there is one.

To bundle a photo with the app, save it as `assets/photos/places/<place id>.jpg`, set `hasPhoto: true` on the place and add a credit in `lib/data/photo_credits.dart`.

Bundled places without a row in `places` can also have a photo in the bucket. It is named `<place id>.jpg` and listed in `lib/data/stored_photos.dart`.

## Credits

- Photos from Wikimedia Commons, listed in `lib/data/photo_credits.dart` and `lib/data/stored_photos.dart`
- Governorate borders by [Golbez](https://commons.wikimedia.org/wiki/File:Jordan_governorates_blank.png), from [geoBoundaries](https://www.geoboundaries.org), CC BY 2.5
- Locations of hospitals and car rental offices from [OpenStreetMap](https://www.openstreetmap.org/copyright), ODbL 1.0. Phone numbers of car rental offices from the [Land Transport Regulatory Commission](https://ltrc.gov.jo)
- Readex Pro font, SIL Open Font License 1.1
