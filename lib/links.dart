import 'package:url_launcher/url_launcher.dart';

import 'settings/settings_controller.dart';

const emergencyNumber = '911';

Uri mapLink(MapApp app, double lat, double lng) => switch (app) {
  MapApp.google => Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': '$lat,$lng'}),
  MapApp.apple => Uri.https('maps.apple.com', '/', {'ll': '$lat,$lng', 'q': '$lat,$lng'}),
  MapApp.waze => Uri.https('waze.com', '/ul', {'ll': '$lat,$lng', 'navigate': 'yes'}),
};

/// Finds a place by name, for services without exact coordinates here.
Uri mapSearchLink(MapApp app, String query) => switch (app) {
  MapApp.google => Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': query}),
  MapApp.apple => Uri.https('maps.apple.com', '/', {'q': query}),
  MapApp.waze => Uri.https('waze.com', '/ul', {'q': query}),
};

Uri callLink(String number) => Uri(scheme: 'tel', path: number.replaceAll(' ', ''));

/// Returns false when nothing on the device can open the link.
Future<bool> openLink(Uri link) async {
  try {
    return await launchUrl(link, mode: LaunchMode.externalApplication);
  } on Exception {
    return false;
  }
}
