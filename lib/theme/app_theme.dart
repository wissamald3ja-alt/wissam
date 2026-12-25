import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPageTransitionsBuilder;
import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const rose = Color(0xFFA1293F);
  static const _font = 'Readex Pro';

  static const maxContentWidth = 760.0;

  static ThemeData light({required bool arabic, bool reduceMotion = false}) =>
      _build(lightScheme, arabic: arabic, reduceMotion: reduceMotion);

  static ThemeData dark({required bool arabic, bool reduceMotion = false}) =>
      _build(darkScheme, arabic: arabic, reduceMotion: reduceMotion);

  /// The current theme with accent colours made from [tone].
  static ThemeData toned(BuildContext context, Color tone) {
    final base = Theme.of(context);
    final scheme = base.colorScheme;
    if (base.brightness == Brightness.light) {
      return base.copyWith(
        colorScheme: scheme.copyWith(
          primary: tone,
          onPrimary: Colors.white,
          primaryContainer: Color.lerp(scheme.surface, tone, 0.13),
        ),
      );
    }
    final accents = _darkAccents[tone] ??= ColorScheme.fromSeed(
      seedColor: tone,
      brightness: Brightness.dark,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    );
    return base.copyWith(
      colorScheme: scheme.copyWith(
        primary: accents.primary,
        onPrimary: accents.onPrimary,
        primaryContainer: Color.lerp(scheme.surface, tone, 0.42),
      ),
    );
  }

  static final _darkAccents = <Color, ColorScheme>{};

  static const lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: rose,
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFF9DDE1),
    onPrimaryContainer: Color(0xFF5B0F20),
    secondary: Color(0xFF0B6670),
    onSecondary: Color(0xFFFFFFFF),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFFCFBFC),
    onSurface: Color(0xFF1D1A20),
    onSurfaceVariant: Color(0xFF5B5560),
    surfaceContainerLow: Color(0xFFF5F3F6),
    surfaceContainerHigh: Color(0xFFE9E6EB),
    surfaceContainerHighest: Color(0xFFE2DEE5),
    outline: Color(0xFF7D7682),
    outlineVariant: Color(0xFFD8D3DB),
    inverseSurface: Color(0xFF322E36),
    onInverseSurface: Color(0xFFF5F1F6),
    inversePrimary: Color(0xFFFFB1BA),
  );

  static const darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFFFB1BA),
    onPrimary: Color(0xFF5B0F20),
    primaryContainer: Color(0xFF7D2134),
    onPrimaryContainer: Color(0xFFFFDADE),
    secondary: Color(0xFF86D2DC),
    onSecondary: Color(0xFF06373D),
    error: Color(0xFFF2B8B5),
    onError: Color(0xFF601410),
    surface: Color(0xFF141217),
    onSurface: Color(0xFFEFEBF0),
    onSurfaceVariant: Color(0xFFBDB6C2),
    surfaceContainerLow: Color(0xFF1B181E),
    surfaceContainerHigh: Color(0xFF2B272F),
    surfaceContainerHighest: Color(0xFF36313A),
    outline: Color(0xFF968F9C),
    outlineVariant: Color(0xFF423C47),
    inverseSurface: Color(0xFFEFEBF0),
    onInverseSurface: Color(0xFF322E36),
    inversePrimary: rose,
  );

  static ThemeData _build(ColorScheme scheme, {required bool arabic, required bool reduceMotion}) {
    final text = _textTheme(scheme, arabic: arabic);
    final button = RoundedRectangleBorder(borderRadius: BorderRadius.circular(16));
    return ThemeData(
      colorScheme: scheme,
      fontFamily: _font,
      textTheme: text,
      pageTransitionsTheme: reduceMotion
          ? PageTransitionsTheme(
              builders: {
                for (final platform in TargetPlatform.values) platform: const _NoTransition(),
                TargetPlatform.iOS: const _InstantCupertino(),
              },
            )
          : null,
      appBarTheme: AppBarThemeData(
        backgroundColor: scheme.surface,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(minimumSize: const Size(64, 56), shape: button),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          minimumSize: const Size(64, 52),
          shape: button,
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: scheme.primary,
          selectedForegroundColor: scheme.onPrimary,
          foregroundColor: scheme.onSurface,
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      listTileTheme: ListTileThemeData(
        titleTextStyle: text.titleMedium,
        subtitleTextStyle: text.bodySmall,
        iconColor: scheme.onSurfaceVariant,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        showDragHandle: true,
        constraints: const BoxConstraints(maxWidth: maxContentWidth),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  static TextTheme _textTheme(ColorScheme scheme, {required bool arabic}) {
    TextStyle style(double size, double height, FontWeight weight) => TextStyle(
      fontFamily: _font,
      fontSize: size,
      height: arabic ? height + 0.12 : height,
      fontWeight: weight,
      // Material's own spacing would break the joins between Arabic letters.
      letterSpacing: 0,
      color: scheme.onSurface,
      leadingDistribution: TextLeadingDistribution.even,
    );
    return TextTheme(
      displayMedium: style(46, 1.12, FontWeight.w600),
      displaySmall: style(38, 1.15, FontWeight.w600),
      headlineLarge: style(32, 1.2, FontWeight.w600),
      headlineMedium: style(27, 1.22, FontWeight.w600),
      headlineSmall: style(22, 1.28, FontWeight.w600),
      titleLarge: style(20, 1.3, FontWeight.w600),
      titleMedium: style(17, 1.35, FontWeight.w500),
      titleSmall: style(15, 1.4, FontWeight.w500),
      bodyLarge: style(16.5, 1.6, FontWeight.w400),
      bodyMedium: style(15, 1.5, FontWeight.w400),
      bodySmall: style(13, 1.45, FontWeight.w400).copyWith(color: scheme.onSurfaceVariant),
      labelLarge: style(15, 1.3, FontWeight.w500),
      labelMedium: style(13, 1.3, FontWeight.w500),
    );
  }
}

extension PhotoTextStyle on TextStyle {
  TextStyle get onPhoto => copyWith(
    color: Colors.white,
    shadows: const [Shadow(color: Color(0x99000000), blurRadius: 14)],
  );
}

class TonedTheme extends StatelessWidget {
  const TonedTheme({super.key, required this.tone, required this.builder});

  final Color tone;
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) => Theme(
    data: AppTheme.toned(context, tone),
    child: Builder(builder: builder),
  );
}

class _NoTransition extends PageTransitionsBuilder {
  const _NoTransition();

  @override
  Duration get transitionDuration => Duration.zero;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => child;
}

/// No animation, but keeps the swipe back gesture.
class _InstantCupertino extends CupertinoPageTransitionsBuilder {
  const _InstantCupertino();

  @override
  Duration get transitionDuration => Duration.zero;
}
