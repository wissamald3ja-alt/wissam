import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'layout.dart';

/// Photo header that collapses into an app bar.
class PhotoAppBar extends StatelessWidget {
  const PhotoAppBar({
    super.key,
    required this.color,
    required this.height,
    required this.photo,
    required this.headline,
    required this.title,
    this.actions = const [],
    this.bottom,
    this.showBack = true,
  });

  final Color color;

  /// Expanded height. Less on short screens.
  final double height;
  final Widget photo;
  final Widget headline;

  /// Shown in the collapsed bar.
  final String title;

  final List<Widget> actions;
  final PreferredSizeWidget? bottom;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final margins = pageMargins(context);
    final bottomHeight = bottom?.preferredSize.height ?? 0;
    return SliverAppBar(
      pinned: true,
      expandedHeight: openHeaderHeight(context, height, bottom: bottomHeight),
      backgroundColor: color,
      foregroundColor: Colors.white,
      systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      excludeHeaderSemantics: true,
      automaticallyImplyLeading: false,
      leading: showBack
          ? Center(
              child: OverPhotoButton(
                icon: Icons.arrow_back_rounded,
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            )
          : null,
      titleSpacing: showBack ? null : margins.left - MediaQuery.paddingOf(context).left,
      title: Builder(
        builder: (context) => AnimatedOpacity(
          opacity: _openness(context) < 0.3 ? 1 : 0,
          duration: const Duration(milliseconds: 160),
          child: Semantics(header: true, namesRoute: true, child: Text(title)),
        ),
      ),
      actions: [...actions, const SizedBox(width: 8)],
      bottom: bottom,
      flexibleSpace: Builder(
        builder: (context) {
          final openness = _openness(context);
          return Stack(
            fit: StackFit.expand,
            children: [
              Opacity(opacity: ((openness - 0.1) / 0.6).clamp(0, 1), child: photo),
              Opacity(
                opacity: openness,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x73000000), Color(0x1A000000), Color(0xD9000000)],
                      stops: [0, 0.35, 1],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: margins.left,
                right: margins.right,
                bottom: bottomHeight + 20,
                child: Opacity(
                  opacity: ((openness - 0.4) / 0.5).clamp(0, 1),
                  child: MediaQuery.withClampedTextScaling(maxScaleFactor: 1.2, child: headline),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// From 0 when collapsed to 1 when fully open.
  double _openness(BuildContext context) {
    final bar = context.dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>()!;
    final range = bar.maxExtent - bar.minExtent;
    return range > 0 ? (bar.currentExtent - bar.minExtent) / range : 0;
  }
}

class OverPhotoButton extends StatelessWidget {
  const OverPhotoButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: onPressed,
    tooltip: tooltip,
    icon: Icon(icon),
    style: IconButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: const Color(0x59000000),
      focusColor: Colors.white.withValues(alpha: 0.35),
      minimumSize: const Size(48, 48),
    ),
  );
}
