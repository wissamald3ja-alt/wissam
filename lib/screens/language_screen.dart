import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../settings/settings_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/layout.dart';

/// Shown on first launch. Not localised, because both languages are always visible.
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  static const _background = Color(0xFF1C1013);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Scaffold(
          backgroundColor: _background,
          body: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset('assets/photos/siq.jpg', fit: BoxFit.cover, excludeFromSemantics: true),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x40000000), Color(0x33000000), Color(0xE61C1013), _background],
                    stops: [0, 0.45, 0.8, 1],
                  ),
                ),
              ),
              SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight - 44),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const _Wordmark(),
                          Text(
                            'Masar Jordan',
                            textAlign: TextAlign.center,
                            style: text.titleLarge?.copyWith(color: Colors.white),
                          ),
                          const SizedBox(height: 40),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 480),
                            child: const Row(
                              children: [
                                Expanded(
                                  child: _LanguageButton(code: 'en', name: 'English'),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: _LanguageButton(code: 'ar', name: 'العربية'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark();

  /// Kashida length on the font's HEXP axis, from 0 to 100.
  static const _kashida = 60.0;

  @override
  Widget build(BuildContext context) {
    final animate = !MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: animate ? 0 : _kashida, end: _kashida),
      duration: const Duration(milliseconds: 1600),
      curve: Curves.easeInOutCubic,
      builder: (context, kashida, _) => FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          'مسار الأردن',
          textDirection: TextDirection.rtl,
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            fontFamily: 'Readex Pro',
            fontSize: 60,
            height: 1.5,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontVariations: [const FontVariation('wght', 600), FontVariation('HEXP', kashida)],
          ),
        ),
      ),
    );
  }
}

class _LanguageButton extends StatelessWidget {
  const _LanguageButton({required this.code, required this.name});

  final String code;
  final String name;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    clipBehavior: Clip.antiAlias,
    child: ForeignText(
      languageCode: code,
      child: Semantics(
        button: true,
        child: InkWell(
          // The button is white in the dark theme too.
          focusColor: Colors.black12,
          onTap: () => Settings.read(context).setLanguage(code),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                name,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(color: AppTheme.lightScheme.onSurface),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
