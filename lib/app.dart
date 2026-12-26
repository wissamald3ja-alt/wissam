import 'package:material_ui/material_ui.dart';

import 'data/catalog_controller.dart';
import 'l10n/formats.dart';
import 'location/location_controller.dart';
import 'screens/home_screen.dart';
import 'screens/language_screen.dart';
import 'settings/settings_controller.dart';
import 'theme/app_theme.dart';

// Keep in step with pubspec.yaml.
const appVersion = '1.0.0';

class MasarApp extends StatelessWidget {
  const MasarApp({
    super.key,
    required this.settings,
    required this.location,
    required this.catalog,
  });

  final SettingsController settings;
  final LocationController location;
  final CatalogController catalog;

  @override
  Widget build(BuildContext context) => Settings(
    controller: settings,
    child: UserLocation(
      controller: location,
      child: Catalog(
        controller: catalog,
        child: Builder(
          builder: (context) {
            final settings = Settings.of(context);
            final arabic = settings.locale?.languageCode == 'ar';
            final reduceMotion = settings.reduceMotion;
            return MaterialApp(
              onGenerateTitle: (context) => context.l10n.appName,
              debugShowCheckedModeBanner: false,
              locale: settings.locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              theme: AppTheme.light(arabic: arabic, reduceMotion: reduceMotion),
              darkTheme: AppTheme.dark(arabic: arabic, reduceMotion: reduceMotion),
              themeMode: settings.themeMode,
              themeAnimationDuration: reduceMotion ? Duration.zero : kThemeAnimationDuration,
              builder: (context, child) => _DisplaySettings(child: child!),
              home: const _FirstScreen(),
            );
          },
        ),
      ),
    ),
  );
}

/// Adds the app's text size and motion settings to the phone's own.
class _DisplaySettings extends StatelessWidget {
  const _DisplaySettings({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final settings = Settings.of(context);
    final media = MediaQuery.of(context);
    final phoneScale = media.textScaler.scale(16) / 16;
    return MediaQuery(
      data: media.copyWith(
        textScaler: TextScaler.linear((phoneScale * settings.textScale).clamp(0.8, 2.0)),
        disableAnimations: media.disableAnimations || media.reduceMotion || settings.reduceMotion,
      ),
      child: child,
    );
  }
}

class _FirstScreen extends StatelessWidget {
  const _FirstScreen();

  @override
  Widget build(BuildContext context) {
    final hasLanguage = Settings.of(context).locale != null;
    return AnimatedSwitcher(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 500),
      // The home screen must not take taps meant for the language buttons.
      transitionBuilder: (child, animation) => AnimatedBuilder(
        animation: animation,
        builder: (context, child) => IgnorePointer(ignoring: !animation.isCompleted, child: child),
        child: FadeTransition(opacity: animation, child: child),
      ),
      child: hasLanguage ? const HomeScreen() : const LanguageScreen(),
    );
  }
}
