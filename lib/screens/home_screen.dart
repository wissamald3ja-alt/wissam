import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../data/catalog_controller.dart';
import '../l10n/formats.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/layout.dart';
import '../widgets/photo_app_bar.dart';
import '../widgets/place_row.dart';
import '../widgets/region_section.dart';
import '../widgets/saved_places.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  final _query = TextEditingController();
  final _focus = FocusNode();

  String _searchText = '';
  bool _keyboardOpen = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _query.addListener(_onQueryChange);
    _focus.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _query.dispose();
    _focus.dispose();
    super.dispose();
  }

  /// Android's back button hides the keyboard but leaves the field focused.
  @override
  void didChangeMetrics() {
    final wasOpen = _keyboardOpen;
    _keyboardOpen = View.of(context).viewInsets.bottom > 0;
    if (wasOpen && !_keyboardOpen) _focus.unfocus();
  }

  ScrollController get _scroll => PrimaryScrollController.of(context);

  double get _searchHeight => 76 + 24 * extraTextScale(context);

  double get _collapsedHeight => kToolbarHeight + _searchHeight;

  double get _expandedHeight => openHeaderHeight(context, 400, bottom: _searchHeight);

  /// The header collapses while searching so the keyboard can't cover the field.
  /// Moving the scroll offset by the same amount keeps the list still.
  void _onFocusChange() {
    setState(() {});
    if (_searchText.isNotEmpty || !_scroll.hasClients) return;
    final change = _expandedHeight - _collapsedHeight;
    final position = _scroll.position;
    position.correctBy(_focus.hasFocus ? -min(change, max(0.0, position.pixels)) : change);
  }

  void _onQueryChange() {
    final query = _query.text.trim();
    if (query == _searchText) return;
    setState(() => _searchText = query);
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: _searchText.isEmpty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _query.clear();
      },
      child: Scaffold(
        body: CustomScrollView(
          primary: true,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            PhotoAppBar(
              color: const Color(0xFF2A1A20),
              height: _focus.hasFocus || _searchText.isNotEmpty
                  ? _collapsedHeight
                  : _expandedHeight,
              showBack: false,
              title: l10n.appName,
              photo: Image.asset(
                'assets/photos/home.jpg',
                fit: BoxFit.cover,
                excludeFromSemantics: true,
              ),
              headline: Semantics(
                header: true,
                namesRoute: true,
                child: Text(
                  l10n.welcomeTitle,
                  style: Theme.of(context).textTheme.displaySmall?.onPhoto,
                ),
              ),
              actions: [
                OverPhotoButton(
                  icon: Icons.settings_rounded,
                  tooltip: l10n.settings,
                  onPressed: () => openScreen(context, const SettingsScreen()),
                ),
              ],
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(_searchHeight),
                child: _SearchField(controller: _query, focusNode: _focus),
              ),
            ),
            if (_searchText.isNotEmpty)
              _SearchResults(query: _searchText)
            else ...[
              const SliverToBoxAdapter(child: SavedPlaces()),
              for (final region in Region.values)
                SliverToBoxAdapter(
                  child: PageWidth(child: RegionSection(region: region)),
                ),
            ],
            SliverToBoxAdapter(child: SizedBox(height: 32 + MediaQuery.paddingOf(context).bottom)),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.focusNode});

  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    );
    return PageWidth(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) => Semantics(
            // Screen readers read the hint only while the field is empty.
            label: controller.text.isEmpty ? null : context.l10n.searchHint,
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              textInputAction: TextInputAction.search,
              style: theme.textTheme.bodyLarge,
              decoration: InputDecoration(
                hintText: context.l10n.searchHint,
                hintStyle: theme.textTheme.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
                filled: true,
                fillColor: scheme.surface,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: border,
                focusedBorder: border.copyWith(
                  borderSide: BorderSide(color: scheme.primary, width: 2),
                ),
                prefixIcon: Icon(Icons.search_rounded, color: scheme.onSurfaceVariant),
                suffixIcon: controller.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: controller.clear,
                        tooltip: context.l10n.clearSearch,
                        icon: const Icon(Icons.close_rounded),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchResults extends StatelessWidget {
  const _SearchResults({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final results = Catalog.of(context).searchPlaces(query);
    if (results.isEmpty) {
      return SliverToBoxAdapter(
        child: PageWidth(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 40, 20, 0),
            child: Semantics(
              liveRegion: true,
              child: Text(context.l10n.searchEmpty(query), style: text.titleLarge),
            ),
          ),
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(10, 16, 10, 0),
      sliver: SliverList.builder(
        itemCount: results.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return PageWidth(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
                child: Semantics(
                  liveRegion: true,
                  child: Text(context.l10n.searchResults(results.length), style: text.bodySmall),
                ),
              ),
            );
          }
          final (place, governorate) = results[index - 1];
          return PageWidth(
            child: PlaceRow(place: place, governorate: governorate, showGovernorate: true),
          );
        },
      ),
    );
  }
}
