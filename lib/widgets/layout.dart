import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Limits the content width and keeps it clear of side notches.
class PageWidth extends StatelessWidget {
  const PageWidth({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    bottom: false,
    child: Align(
      alignment: Alignment.topCenter,
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
        child: SizedBox(width: double.infinity, child: child),
      ),
    ),
  );
}

/// Margins that line a full-width header up with [PageWidth].
EdgeInsets pageMargins(BuildContext context) {
  final padding = MediaQuery.paddingOf(context);
  final free = MediaQuery.sizeOf(context).width - padding.horizontal - AppTheme.maxContentWidth;
  final side = 20 + max(0.0, free / 2);
  return EdgeInsets.only(left: padding.left + side, right: padding.right + side);
}

/// Shortens photo headers that would fill a landscape or split screen.
double openHeaderHeight(BuildContext context, double height, {double bottom = 0}) {
  final limited = min(height, MediaQuery.sizeOf(context).height * 0.6 + bottom / 2);
  // On a fraction of a pixel, the bar's colour shows as a line under the photo.
  final pixelRatio = MediaQuery.devicePixelRatioOf(context);
  return (limited * pixelRatio).floorToDouble() / pixelRatio;
}

/// 0 at normal text size, 1 at 200%.
double extraTextScale(BuildContext context) =>
    (MediaQuery.textScalerOf(context).scale(16) / 16 - 1).clamp(0.0, 1.0);

class Heading extends StatelessWidget {
  const Heading(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    header: true,
    child: Text(text, style: style ?? Theme.of(context).textTheme.headlineSmall),
  );
}

class Fact extends StatelessWidget {
  const Fact({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: text.bodySmall),
          const SizedBox(height: 2),
          Text(value, style: text.titleMedium),
        ],
      ),
    );
  }
}

/// Text in a language other than the app's own.
class ForeignText extends StatelessWidget {
  const ForeignText({super.key, required this.languageCode, required this.child});

  final String languageCode;
  final Widget child;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    localeForSubtree: Locale(languageCode),
    child: Directionality(
      textDirection: languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      child: child,
    ),
  );
}

void openScreen(BuildContext context, Widget screen) {
  // A focused text field would open the keyboard again on the way back.
  final focus = FocusManager.instance.primaryFocus;
  if (focus?.context?.findAncestorWidgetOfExactType<EditableText>() != null) focus!.unfocus();
  Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
}

void openSheet(BuildContext context, Widget sheet) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  sheetAnimationStyle: MediaQuery.disableAnimationsOf(context) ? AnimationStyle.noAnimation : null,
  builder: (_) => sheet,
);

void showMessage(BuildContext context, String message, {SnackBarAction? action}) {
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        action: action,
        // Gives screen reader users time to reach the button.
        persist: action != null && MediaQuery.accessibleNavigationOf(context),
      ),
    );
}
