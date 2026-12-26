import 'package:flutter/material.dart';

import '../app/looks/kit/comic/comic_bubble.dart';
import '../app/looks/kit/look_kit.dart';
import '../app/looks/look_theme.dart';
import '../core/feel/game_feel.dart';
import '../core/game_registry.dart';
import '../l10n/game_texts.dart';
import '../l10n/l10n.dart';
import 'game_card.dart';
import 'home_banner.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';

  /// A registry category (English, its id), or null for all games.
  String? _selectedCategory;

  /// Categories in the order of their names in the player's language.
  List<String> _categories(AppLocalizations l) {
    final cats = kGames.map((g) => g.category).toSet().toList()
      ..sort((a, b) => categoryLabel(l, a).compareTo(categoryLabel(l, b)));
    return cats;
  }

  /// Matches the player's language and English alike: a name learnt in
  /// either finds the game.
  List<GameMeta> _filtered(AppLocalizations l) {
    final q = _query.toLowerCase();
    return kGames.where((g) {
      final matchesQuery =
          q.isEmpty ||
          [
            g.localName(l),
            g.localCategory(l),
            g.localDescription(l),
            g.name,
            g.category,
            g.description,
          ].any((text) => text.toLowerCase().contains(q));
      final matchesCat =
          _selectedCategory == null || g.category == _selectedCategory;
      return matchesQuery && matchesCat;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final l = context.l10n;
    final filtered = _filtered(l);
    final scaler = MediaQuery.textScalerOf(context);

    return Scaffold(
      backgroundColor: look.colors.background,
      bottomNavigationBar: const HomeBanner(),
      body: LookBackground(
        child: SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                sliver: SliverList.list(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: LookHeading(
                            l.appTitle,
                            level: LookHeadingLevel.hero,
                            fontSize: 40,
                          ),
                        ),
                        LookIconButton(
                          icon: Icons.settings_rounded,
                          tooltip: l.settingsTitle,
                          onTap: () {
                            GameFeel.tick();
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const SettingsScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const LookMascot(size: 64),
                        const SizedBox(width: 6),
                        Expanded(
                          child: ComicBubble(
                            child: Text(
                              l.homeTagline,
                              style: look.text.body(15),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      decoration: InputDecoration(
                        hintText: l.homeSearchHint,
                        prefixIcon: const Icon(Icons.search_rounded),
                      ),
                      style: look.text.body(16),
                      onChanged: (v) => setState(() => _query = v),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: _CategoryChips(
                  categories: _categories(l),
                  selected: _selectedCategory,
                  onSelected: (c) {
                    GameFeel.tick();
                    setState(() => _selectedCategory = c);
                  },
                ),
              ),
              if (filtered.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const LookMascot(mood: LookMascotMood.sad, size: 80),
                      const SizedBox(height: 8),
                      Text(l.homeNoResults, style: look.text.body(16)),
                    ],
                  ),
                )
              else
                SliverLayoutBuilder(
                  builder: (context, constraints) {
                    const pad = 16.0;
                    const gap = 14.0;
                    final width = constraints.crossAxisExtent - pad * 2;
                    final cols = (width / 170).floor().clamp(2, 6);
                    final cell = (width - gap * (cols - 1)) / cols;
                    return SliverPadding(
                      padding: const EdgeInsets.fromLTRB(pad, 14, pad, 28),
                      sliver: SliverGrid.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          crossAxisSpacing: gap,
                          mainAxisSpacing: gap,
                          mainAxisExtent:
                              cell + GameCard.captionHeight(scaler) + 4,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (ctx, i) => GameCard(
                          key: ValueKey(filtered[i].id),
                          game: filtered[i],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  final List<String> categories;

  /// Null for all games.
  final String? selected;
  final ValueChanged<String?> onSelected;

  const _CategoryChips({
    required this.categories,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
      child: Row(
        children: [
          for (final String? cat in [null, ...categories]) ...[
            LookChip(
              label: cat == null ? l.homeCategoryAll : categoryLabel(l, cat),
              selected: cat == selected,
              onTap: () => onSelected(cat),
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
