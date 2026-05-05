import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ── Constants ──────────────────────────────────────────────────────────────────

const _prefsKey = 'game_45_wins';
const _pits = 6;
const _startStones = 4;

// Indices in flat board array (14 elements):
//   0-5  = player pits (left→right)
//   6    = player store
//   7-12 = AI pits (left→right, but displayed right→left on top row)
//   13   = AI store
const _playerStore = 6;
const _aiStore = 13;

// ── GameScreen ─────────────────────────────────────────────────────────────────

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<int> _board;
  bool _playerTurn = true;
  bool _gameOver = false;
  String _statusMessage = '';
  int _wins = 0;

  @override
  void initState() {
    super.initState();
    _loadWins();
    _newGame();
  }

  Future<void> _loadWins() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _wins = prefs.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveWin() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsKey, _wins);
  }

  void _newGame() {
    _board = List.filled(14, _startStones);
    _board[_playerStore] = 0;
    _board[_aiStore] = 0;
    _playerTurn = true;
    _gameOver = false;
    _statusMessage = 'Your turn';
  }

  // Returns true if last stone landed in own store (extra turn)
  bool _sow(int pitIndex) {
    int stones = _board[pitIndex];
    if (stones == 0) return false;

    _board[pitIndex] = 0;
    int idx = pitIndex;

    while (stones > 0) {
      idx = (idx + 1) % 14;
      // Skip opponent's store
      if (_playerTurn && idx == _aiStore) continue;
      if (!_playerTurn && idx == _playerStore) continue;
      _board[idx]++;
      stones--;
    }

    // Check capture: last stone in empty pit on own side
    if (_playerTurn && idx >= 0 && idx < _pits && _board[idx] == 1) {
      final opposite = 12 - idx; // AI pit opposite
      if (_board[opposite] > 0) {
        _board[_playerStore] += _board[opposite] + 1;
        _board[opposite] = 0;
        _board[idx] = 0;
      }
    } else if (!_playerTurn && idx >= 7 && idx < 13 && _board[idx] == 1) {
      final opposite = 12 - idx; // Player pit opposite
      if (_board[opposite] > 0) {
        _board[_aiStore] += _board[opposite] + 1;
        _board[opposite] = 0;
        _board[idx] = 0;
      }
    }

    // Extra turn if last stone in own store
    if (_playerTurn && idx == _playerStore) return true;
    if (!_playerTurn && idx == _aiStore) return true;
    return false;
  }

  bool _playerSideEmpty() => _board.sublist(0, _pits).every((s) => s == 0);
  bool _aiSideEmpty() => _board.sublist(7, 13).every((s) => s == 0);

  void _checkGameOver() {
    if (_playerSideEmpty() || _aiSideEmpty()) {
      // Collect remaining
      for (int i = 0; i < _pits; i++) {
        _board[_playerStore] += _board[i];
        _board[i] = 0;
      }
      for (int i = 7; i < 13; i++) {
        _board[_aiStore] += _board[i];
        _board[i] = 0;
      }
      _gameOver = true;
      if (_board[_playerStore] > _board[_aiStore]) {
        _wins++;
        _saveWin();
        _statusMessage = 'You win! 🎉 (${_board[_playerStore]} vs ${_board[_aiStore]})';
      } else if (_board[_aiStore] > _board[_playerStore]) {
        _statusMessage = 'AI wins! (${_board[_playerStore]} vs ${_board[_aiStore]})';
      } else {
        _statusMessage = 'Tie! (${_board[_playerStore]} vs ${_board[_aiStore]})';
      }
    }
  }

  void _onPlayerTap(int pitIndex) {
    if (!_playerTurn || _gameOver || _board[pitIndex] == 0) return;
    setState(() {
      final extraTurn = _sow(pitIndex);
      _checkGameOver();
      if (!_gameOver) {
        if (extraTurn) {
          _statusMessage = 'Extra turn!';
        } else {
          _playerTurn = false;
          _statusMessage = 'AI thinking…';
        }
      }
    });

    if (!_playerTurn && !_gameOver) {
      Future.delayed(const Duration(milliseconds: 600), _aiMove);
    }
  }

  void _aiMove() {
    if (_gameOver) return;
    final validMoves = <int>[];
    for (int i = 7; i < 13; i++) {
      if (_board[i] > 0) validMoves.add(i);
    }
    if (validMoves.isEmpty) {
      setState(() {
        _checkGameOver();
        if (!_gameOver) {
          _playerTurn = true;
          _statusMessage = 'Your turn';
        }
      });
      return;
    }

    // Greedy: prefer extra-turn move
    int? extraTurnMove;
    int bestCaptureMove = -1;
    int bestCapture = -1;

    for (final move in validMoves) {
      // Simulate to check if it lands in AI store
      final sim = List<int>.from(_board);
      int stones = sim[move];
      sim[move] = 0;
      int idx = move;
      while (stones > 0) {
        idx = (idx + 1) % 14;
        if (idx == _playerStore) continue;
        stones--;
      }
      if (idx == _aiStore) {
        extraTurnMove = move;
        break;
      }
      // Check capture value
      if (idx >= 7 && idx < 13 && sim[idx] == 0) {
        final opposite = 12 - idx;
        final captured = _board[opposite];
        if (captured > bestCapture) {
          bestCapture = captured;
          bestCaptureMove = move;
        }
      }
    }

    int chosen;
    if (extraTurnMove != null) {
      chosen = extraTurnMove;
    } else if (bestCaptureMove != -1 && bestCapture > 0) {
      chosen = bestCaptureMove;
    } else {
      chosen = validMoves[Random().nextInt(validMoves.length)];
    }

    setState(() {
      final extraTurn = _sow(chosen);
      _checkGameOver();
      if (!_gameOver) {
        if (extraTurn) {
          _statusMessage = 'AI gets extra turn…';
        } else {
          _playerTurn = true;
          _statusMessage = 'Your turn';
        }
      }
    });

    if (!_playerTurn && !_gameOver) {
      Future.delayed(const Duration(milliseconds: 700), _aiMove);
    }
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mancala'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16))),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'New Game',
            onPressed: () => setState(_newGame),
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildStatusBar(),
          const SizedBox(height: 12),
          _buildBoard(),
          const SizedBox(height: 12),
          _buildScoreRow(),
        ],
      ),
        ),
    );
  }

  Widget _buildStatusBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      color: _playerTurn && !_gameOver ? Colors.blue.shade50 : Colors.orange.shade50,
      width: double.infinity,
      child: Text(
        _statusMessage,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildScoreRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStoreLabel('AI Store', _board[_aiStore], Colors.orange.shade200),
        _buildStoreLabel('Your Store', _board[_playerStore], Colors.blue.shade200),
      ],
    );
  }

  Widget _buildStoreLabel(String label, int count, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        CircleAvatar(
          radius: 28,
          backgroundColor: color,
          child: Text('$count', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildBoard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          // AI store (left side)
          _buildStore(_board[_aiStore], Colors.orange.shade300, label: 'AI'),
          // Pits columns
          Expanded(
            child: Column(
              children: [
                // AI pits: displayed right-to-left (pit 5 on left, pit 0 on right)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(_pits, (i) {
                    final pitIdx = 7 + (5 - i); // reversed
                    return _buildPit(pitIdx, isPlayer: false);
                  }),
                ),
                const SizedBox(height: 8),
                // Divider
                Container(height: 2, color: Colors.grey.shade400),
                const SizedBox(height: 8),
                // Player pits: left to right
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(_pits, (i) {
                    return _buildPit(i, isPlayer: true);
                  }),
                ),
              ],
            ),
          ),
          // Player store (right side)
          _buildStore(_board[_playerStore], Colors.blue.shade300, label: 'You'),
        ],
      ),
    );
  }

  Widget _buildStore(int count, Color color, {required String label}) {
    return SizedBox(
      width: 56,
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Container(
            width: 50,
            height: 110,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.grey.shade600, width: 2),
            ),
            alignment: Alignment.center,
            child: Text(
              '$count',
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPit(int boardIdx, {required bool isPlayer}) {
    final count = _board[boardIdx];
    final isValid = isPlayer && _playerTurn && !_gameOver && count > 0;
    final color = isPlayer
        ? (isValid ? Colors.blue.shade300 : Colors.blue.shade100)
        : Colors.orange.shade100;

    return GestureDetector(
      onTap: isPlayer ? () => _onPlayerTap(boardIdx) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isValid ? Colors.blue.shade700 : Colors.grey.shade500,
            width: isValid ? 2.5 : 1.5,
          ),
          boxShadow: isValid
              ? [BoxShadow(color: Colors.blue.shade200, blurRadius: 6, spreadRadius: 1)]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          '$count',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: count == 0 ? Colors.grey.shade400 : Colors.black87,
          ),
        ),
      ),
    );
  }
}
