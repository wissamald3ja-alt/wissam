import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../data/catalog_controller.dart';
import '../l10n/formats.dart';
import '../links.dart';
import '../settings/settings_controller.dart';
import '../widgets/credits_sheet.dart';
import '../widgets/layout.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = Settings.of(context);
    final catalog = Catalog.of(context);
    final savedCount = settings.savedPlaces.where((id) => catalog.findPlace(id) != null).length;
    final hasAppleMaps =
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        primary: true,
        padding: EdgeInsets.only(bottom: 32 + MediaQuery.paddingOf(context).bottom),
        children: [
          _Section(
            title: l10n.sectionDisplay,
            children: [
              _Choice(
                label: l10n.language,
                child: _Segments(
                  values: const ['ar', 'en'],
                  selected: context.languageCode,
                  labelOf: (code) => code == 'ar' ? 'العربية' : 'English',
                  onSelected: settings.setLanguage,
                ),
              ),
              _Choice(
                label: l10n.theme,
                child: _Segments(
                  values: ThemeMode.values,
                  selected: settings.themeMode,
                  labelOf: (mode) => switch (mode) {
                    ThemeMode.system => l10n.themeSystem,
                    ThemeMode.light => l10n.themeLight,
                    ThemeMode.dark => l10n.themeDark,
                  },
                  onSelected: settings.setThemeMode,
                ),
              ),
              _Choice(
                label: l10n.textSize,
                child: _TextSize(settings: settings),
              ),
              SwitchListTile(
                contentPadding: _inset,
                title: Text(l10n.reduceMotion),
                value: settings.reduceMotion,
                onChanged: settings.setReduceMotion,
              ),
            ],
          ),
          _Section(
            title: l10n.sectionTravel,
            children: [
              _Choice(
                label: l10n.distanceUnit,
                child: _Segments(
                  values: DistanceUnit.values,
                  selected: settings.distanceUnit,
                  labelOf: (unit) => switch (unit) {
                    DistanceUnit.kilometres => l10n.unitKilometres,
                    DistanceUnit.miles => l10n.unitMiles,
                  },
                  onSelected: settings.setDistanceUnit,
                ),
              ),
              _Choice(
                label: l10n.mapApp,
                child: _Segments(
                  values: [MapApp.google, if (hasAppleMaps) MapApp.apple, MapApp.waze],
                  selected: settings.mapApp,
                  labelOf: (app) => switch (app) {
                    MapApp.google => l10n.mapGoogle,
                    MapApp.apple => l10n.mapApple,
                    MapApp.waze => l10n.mapWaze,
                  },
                  onSelected: settings.setMapApp,
                ),
              ),
              ListTile(
                contentPadding: _inset,
                leading: Icon(Icons.call_rounded, color: Theme.of(context).colorScheme.error),
                title: Text(l10n.emergency(emergencyNumber)),
                subtitle: Text(l10n.emergencyNote),
                onTap: () async {
                  final opened = await openLink(Uri(scheme: 'tel', path: emergencyNumber));
                  if (!opened && context.mounted) {
                    showMessage(context, context.l10n.couldNotOpenDialler(emergencyNumber));
                  }
                },
              ),
            ],
          ),
          _Section(
            title: l10n.sectionData,
            children: [
              ListTile(
                contentPadding: _inset,
                leading: const Icon(Icons.bookmark_remove_rounded),
                title: Text(l10n.removeSaved),
                subtitle: Text(l10n.savedCount(savedCount)),
                enabled: savedCount > 0,
                onTap: () => _removeSaved(context),
              ),
              ListTile(
                contentPadding: _inset,
                leading: const Icon(Icons.restart_alt_rounded),
                title: Text(l10n.resetSettings),
                onTap: () => _reset(context),
              ),
            ],
          ),
          _Section(
            title: l10n.sectionAbout,
            children: [
              ListTile(
                contentPadding: _inset,
                leading: const Icon(Icons.photo_camera_rounded),
                title: Text(l10n.photoCredits),
                onTap: () => openSheet(context, const CreditsSheet()),
              ),
              ListTile(
                contentPadding: _inset,
                leading: const Icon(Icons.article_rounded),
                title: Text(l10n.licences),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: l10n.appName,
                  applicationVersion: appVersion,
                ),
              ),
              _Note(l10n.travelNote),
              _Note(l10n.version(appVersion)),
            ],
          ),
        ],
      ),
    );
  }

  void _removeSaved(BuildContext context) {
    final settings = Settings.read(context);
    final removed = settings.savedPlaces;
    settings.clearSaved();
    showMessage(
      context,
      context.l10n.savedRemoved,
      action: SnackBarAction(
        label: context.l10n.undo,
        onPressed: () => settings.restoreSaved(removed),
      ),
    );
  }

  Future<void> _reset(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(l10n.resetQuestion),
        content: Text(l10n.resetBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.cancel)),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.resetSettings),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    Settings.read(context).resetToDefaults();
    showMessage(context, l10n.settingsReset);
  }
}

const _inset = EdgeInsets.symmetric(horizontal: 20, vertical: 2);

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => PageWidth(
    child: Padding(
      padding: const EdgeInsets.only(top: 20),
      // Without this, screen readers merge the whole section into one item.
      child: Semantics(
        explicitChildNodes: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 8), child: Heading(title)),
            ...children,
          ],
        ),
      ),
    ),
  );
}

class _Choice extends StatelessWidget {
  const _Choice({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        child,
      ],
    ),
  );
}

class _Note extends StatelessWidget {
  const _Note(this.message);

  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
    child: Text(message, style: Theme.of(context).textTheme.bodySmall),
  );
}

class _Segments<T> extends StatelessWidget {
  const _Segments({
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
  });

  final List<T> values;
  final T selected;
  final String Function(T value) labelOf;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => SegmentedButton<T>(
    showSelectedIcon: false,
    expandedInsets: EdgeInsets.zero,
    segments: [
      for (final value in values)
        ButtonSegment(
          value: value,
          label: MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.5,
            child: FittedBox(fit: BoxFit.scaleDown, child: Text(labelOf(value))),
          ),
        ),
    ],
    selected: {selected},
    onSelectionChanged: (selection) => onSelected(selection.first),
  );
}

class _TextSize extends StatelessWidget {
  const _TextSize({required this.settings});

  final SettingsController settings;

  @override
  Widget build(BuildContext context) {
    const scales = SettingsController.textScales;
    final letter = context.isArabic ? 'أ' : 'A';
    Widget sample(double size) => ExcludeSemantics(
      child: Text(
        letter,
        textScaler: TextScaler.noScaling,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: size),
      ),
    );
    return Row(
      children: [
        sample(14),
        Expanded(
          child: MergeSemantics(
            child: Semantics(
              label: context.l10n.textSize,
              child: Slider(
                value: scales.indexOf(settings.textScale).toDouble(),
                max: scales.length - 1,
                divisions: scales.length - 1,
                label: '${(settings.textScale * 100).round()}%',
                semanticFormatterCallback: (value) => '${(scales[value.round()] * 100).round()}%',
                onChanged: (value) => settings.setTextScale(scales[value.round()]),
              ),
            ),
          ),
        ),
        sample(26),
      ],
    );
  }
}
