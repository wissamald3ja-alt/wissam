import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../data/map_shapes.dart';

abstract final class MapPaths {
  static final Map<String, Path> outlines = {
    for (final MapEntry(:key, :value) in governorateOutlines.entries)
      key: Path()
        ..addPolygon([
          for (var i = 0; i < value.length; i += 2)
            Offset(value[i].toDouble(), value[i + 1].toDouble()),
        ], true),
  };

  static Offset project(double lat, double lng) =>
      Offset((lng - mapWest) * mapUnitsPerLng, (mapNorth - lat) * mapUnitsPerLat);
}

class JordanMap extends StatelessWidget {
  const JordanMap({super.key, required this.highlighted, required this.width});

  final Set<String> highlighted;
  final double width;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CustomPaint(
      size: Size(width, width * mapHeight / mapWidth),
      painter: _MapPainter(
        view: const Rect.fromLTWH(0, 0, mapWidth, mapHeight),
        highlighted: highlighted,
        land: scheme.outlineVariant,
        focus: scheme.primary,
        border: scheme.surface,
        borderWidth: 0.4,
      ),
    );
  }
}

class GovernorateMap extends StatelessWidget {
  const GovernorateMap({
    super.key,
    required this.id,
    required this.dots,
    required this.label,
    this.height = 200,
    this.dotRadius = 4.5,
  });

  final String id;

  /// Positions from [MapPaths.project].
  final List<Offset> dots;

  final String label;
  final double height;
  final double dotRadius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bounds = dots.fold(
      MapPaths.outlines[id]!.getBounds(),
      (rect, dot) => rect.expandToInclude(Rect.fromCircle(center: dot, radius: 1)),
    );
    return Semantics(
      image: true,
      label: label,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: ColoredBox(
          color: scheme.surfaceContainerLow,
          child: Stack(
            children: [
              CustomPaint(
                size: Size(double.infinity, height),
                painter: _MapPainter(
                  view: bounds.inflate(bounds.longestSide * 0.09),
                  highlighted: {id},
                  land: scheme.surfaceContainerHighest,
                  focus: Color.alphaBlend(
                    scheme.primary.withValues(alpha: 0.2),
                    scheme.primaryContainer,
                  ),
                  border: scheme.surfaceContainerLow,
                  borderWidth: 2,
                  dots: dots,
                  dotColor: scheme.primary,
                  dotRadius: dotRadius,
                ),
              ),
              Positioned(
                right: 10,
                bottom: 10,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: JordanMap(highlighted: {id}, width: 46),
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

class _MapPainter extends CustomPainter {
  const _MapPainter({
    required this.view,
    required this.highlighted,
    required this.land,
    required this.focus,
    required this.border,
    required this.borderWidth,
    this.dots = const [],
    this.dotColor = const Color(0x00000000),
    this.dotRadius = 0,
  });

  final Rect view;
  final Set<String> highlighted;
  final Color land;
  final Color focus;
  final Color border;
  final double borderWidth;
  final List<Offset> dots;
  final Color dotColor;
  final double dotRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = min(size.width / view.width, size.height / view.height);
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..translate(size.width / 2, size.height / 2)
      ..scale(scale)
      ..translate(-view.center.dx, -view.center.dy);
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = borderWidth / scale
      ..color = border;
    // Highlighted outlines last, so the borders around them don't cover them.
    final ids = [
      ...MapPaths.outlines.keys.where((id) => !highlighted.contains(id)),
      ...highlighted,
    ];
    for (final id in ids) {
      final outline = MapPaths.outlines[id]!;
      canvas
        ..drawPath(outline, Paint()..color = highlighted.contains(id) ? focus : land)
        ..drawPath(outline, stroke);
    }
    for (final dot in dots) {
      canvas
        ..drawCircle(dot, (dotRadius + 1.5) / scale, Paint()..color = border)
        ..drawCircle(dot, dotRadius / scale, Paint()..color = dotColor);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MapPainter old) =>
      old.view != view ||
      old.land != land ||
      old.focus != focus ||
      old.border != border ||
      old.dotColor != dotColor ||
      !listEquals(old.dots, dots) ||
      !setEquals(old.highlighted, highlighted);
}
