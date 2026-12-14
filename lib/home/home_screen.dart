import 'package:flutter/material.dart';

import '../app/looks/kit/comic/comic_bubble.dart';
import '../app/looks/kit/look_kit.dart';
import '../app/looks/look_theme.dart';
import '../core/feel/game_feel.dart';
import '../core/game_registry.dart';
import 'game_card.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';
  String _selectedCategory = 'All';

  List<String> get _categories {
    final cats = kGames.map((g) => g.category).toSet().toList()..sort();
    return ['All', ...cats];
  }

  List<GameMeta> get _filtered {
    final q = _query.toLowerCase();
    return kGames.where((g) {
      final matchesQuery =
          q.isEmpty ||
          g.name.toLowerCase().contains(q) ||
          g.category.toLowerCase().contains(q) ||
          g.description.toLowerCase().contains(q);
      final matchesCat =
          _selectedCategory == 'All' || g.category == _selectedCategory;
      return matchesQuery && matchesCat;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final filtered = _filtered;
    final scaler = MediaQuery.textScalerOf(context);

    return Scaffold(
      backgroundColor: look.colors.background,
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
                        const Expanded(
                          child: LookHeading(
                            'Gamez',
                            level: LookHeadingLevel.hero,
                            fontSize: 40,
                          ),
                        ),
                        LookIconButton(
                          icon: Icons.settings_rounded,
                          tooltip: 'Settings',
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
                              '100 logic games. Pick one and beat your best!',
                              style: look.text.body(15),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      decoration: const InputDecoration(
                        hintText: 'Search games…',
                        prefixIcon: Icon(Icons.search_rounded),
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
                  categories: _categories,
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
                      Text('No games found.', style: look.text.body(16)),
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
  final String selected;
  final ValueChanged<String> onSelected;

  const _CategoryChips({
    required this.categories,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
      child: Row(
        children: [
          for (final cat in categories) ...[
            LookChip(
              label: cat,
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
