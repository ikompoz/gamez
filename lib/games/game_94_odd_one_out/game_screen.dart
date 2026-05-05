import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_94_streak';
  final _rng = Random();

  int _streak = 0;
  int _bestStreak = 0;
  List<String> _items = [];
  int _oddIndex = 0;
  int? _selectedIndex;
  bool _revealed = false;
  String? _feedback;

  static const _categories = [
    {
      'name': 'Colors',
      'groups': [
        ['Red', 'Blue', 'Green', 'Yellow', 'Purple', 'Orange'],
        ['Crimson', 'Scarlet', 'Maroon', 'Teal'],
      ],
      'odd_pool': ['Piano', 'Dog', 'Mars', 'Seven'],
    },
    {
      'name': 'Animals',
      'groups': [
        ['Lion', 'Tiger', 'Leopard', 'Cheetah'],
        ['Salmon', 'Trout', 'Tuna', 'Bass'],
        ['Eagle', 'Hawk', 'Falcon', 'Owl'],
      ],
      'odd_pool': ['Apple', 'Venus', 'Three', 'Hammer'],
    },
    {
      'name': 'Planets',
      'groups': [
        ['Mercury', 'Venus', 'Earth', 'Mars', 'Jupiter', 'Saturn', 'Uranus', 'Neptune'],
      ],
      'odd_pool': ['Sun', 'Moon', 'Comet', 'Asteroid'],
    },
    {
      'name': 'Fruits',
      'groups': [
        ['Apple', 'Pear', 'Peach', 'Plum', 'Mango', 'Grape'],
      ],
      'odd_pool': ['Carrot', 'Potato', 'Onion', 'Cabbage'],
    },
    {
      'name': 'Even numbers',
      'groups': [
        ['2', '4', '6', '8', '10', '12', '14', '16'],
      ],
      'odd_pool': ['3', '5', '7', '9', '11'],
    },
    {
      'name': 'Odd numbers',
      'groups': [
        ['1', '3', '5', '7', '9', '11', '13', '15'],
      ],
      'odd_pool': ['2', '4', '6', '8', '10'],
    },
    {
      'name': 'Shapes',
      'groups': [
        ['Circle', 'Oval', 'Ellipse', 'Sphere'],
        ['Square', 'Rectangle', 'Rhombus', 'Parallelogram'],
        ['Triangle', 'Pentagon', 'Hexagon', 'Octagon'],
      ],
      'odd_pool': ['Red', 'Blue', 'Seven', 'Monday'],
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadStreak();
    _newQuestion();
  }

  Future<void> _loadStreak() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestStreak = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveStreak(int s) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, s);
  }

  void _newQuestion() {
    _selectedIndex = null;
    _revealed = false;
    _feedback = null;

    final cat = _categories[_rng.nextInt(_categories.length)] as Map<String, dynamic>;
    final groups = (cat['groups'] as List).cast<List<String>>();
    final oddPool = (cat['odd_pool'] as List).cast<String>();

    final group = groups[_rng.nextInt(groups.length)];
    final shuffledGroup = List<String>.from(group)..shuffle(_rng);
    final threeFromGroup = shuffledGroup.take(3).toList();

    final odd = oddPool[_rng.nextInt(oddPool.length)];
    final all = [...threeFromGroup, odd]..shuffle(_rng);

    _items = all;
    _oddIndex = _items.indexOf(odd);
  }

  void _tap(int idx) {
    if (_revealed) return;
    setState(() {
      _selectedIndex = idx;
      _revealed = true;
      if (idx == _oddIndex) {
        _streak++;
        if (_streak > _bestStreak) {
          _bestStreak = _streak;
          _saveStreak(_bestStreak);
        }
        _feedback = 'Correct!';
      } else {
        _feedback = 'Wrong! "${_items[_oddIndex]}" was the odd one out.';
        _streak = 0;
      }
    });
    Timer(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _newQuestion());
    });
  }

  Color _cardColor(int idx) {
    if (!_revealed) return Colors.grey[800]!;
    if (idx == _oddIndex) return Colors.green[700]!;
    if (idx == _selectedIndex) return Colors.red[700]!;
    return Colors.grey[800]!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: const Text('Odd One Out', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text('Best: $_bestStreak', style: const TextStyle(color: Colors.white70)),
            ),
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text('Streak: $_streak', style: const TextStyle(color: Colors.white70, fontSize: 18)),
            const SizedBox(height: 8),
            const Text('Tap the odd one out!', style: TextStyle(color: Colors.white54, fontSize: 14)),
            const SizedBox(height: 32),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: List.generate(4, (i) => GestureDetector(
                  onTap: () => _tap(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      color: _cardColor(i),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(
                        _items.isNotEmpty ? _items[i] : '',
                        style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                )),
              ),
            ),
            if (_feedback != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  _feedback!,
                  style: TextStyle(
                    color: _feedback!.startsWith('Correct') ? Colors.greenAccent : Colors.redAccent,
                    fontSize: 18,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
        ),
    );
  }
}
