import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

// Layout tests need the real font.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final font = rootBundle.load('assets/fonts/ReadexPro.ttf');
  await (FontLoader('Readex Pro')..addFont(font)).load();
  await testMain();
}
