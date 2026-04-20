import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app_theme.dart';
import '../../data/baoule_data.dart';
import '../../providers/app_provider.dart';

class WordSearchScreen extends StatefulWidget {
  const WordSearchScreen({super.key});

  @override
  State<WordSearchScreen> createState() => _WordSearchScreenState();
}

class _WordSearchScreenState extends State<WordSearchScreen> {
  static const int _gridSize = 10;
  late List<List<String>> _grid;
  late List<String> _targetWords;
  late List<String> _foundWords;
  late List<List<bool>> _selectedCells;
  late List<List<int?>> _wordIndexCells; // which word index is at each cell

  int? _dragStartRow, _dragStartCol;
  List<List<int>> _currentSelection = [];
  int _score = 0;

  @override
  void initState() {
    super.initState();
    _initGame();
  }

  void _initGame() {
    final allWords = BaouleData.wordSearchWords;
    allWords.shuffle();
    _targetWords = allWords.take(6).toList();
    _foundWords = [];
    _grid = List.generate(_gridSize, (_) => List.filled(_gridSize, ''));
    _selectedCells = List.generate(_gridSize, (_) => List.filled(_gridSize, false));
    _wordIndexCells = List.generate(_gridSize, (_) => List.filled(_gridSize, null));
    _currentSelection = [];
    _score = 0;
    _placeWords();
    _fillRandom();
  }

  static const String _letters = 'ABCDEFGHIJKLMNOPRSTUVWY';

  void _fillRandom() {
    final rng = Random();
    for (int r = 0; r < _gridSize; r++) {
      for (int c = 0; c < _gridSize; c++) {
        if (_grid[r][c].isEmpty) {
          _grid[r][c] = _letters[rng.nextInt(_letters.length)];
        }
      }
    }
  }

  void _placeWords() {
    final rng = Random();
    final directions = [
      [0, 1],   // horizontal
      [1, 0],   // vertical
      [1, 1],   // diagonal
      [0, -1],  // reverse horizontal
      [-1, 0],  // reverse vertical
    ];

    for (int wi = 0; wi < _targetWords.length; wi++) {
      final word = _targetWords[wi];
      bool placed = false;
      int attempts = 0;
      while (!placed && attempts < 100) {
        attempts++;
        final dir = directions[rng.nextInt(directions.length)];
        final dr = dir[0], dc = dir[1];
        final startR = rng.nextInt(_gridSize);
        final startC = rng.nextInt(_gridSize);
        final endR = startR + dr * (word.length - 1);
        final endC = startC + dc * (word.length - 1);
        if (endR < 0 || endR >= _gridSize || endC < 0 || endC >= _gridSize) continue;

        bool canPlace = true;
        for (int i = 0; i < word.length; i++) {
          final r = startR + dr * i, c = startC + dc * i;
          if (_grid[r][c].isNotEmpty && _grid[r][c] != word[i]) {
            canPlace = false;
            break;
          }
        }
        if (!canPlace) continue;

        for (int i = 0; i < word.length; i++) {
          final r = startR + dr * i, c = startC + dc * i;
          _grid[r][c] = word[i];
          _wordIndexCells[r][c] = wi;
        }
        placed = true;
      }
    }
  }

  void _onPanStart(DragStartDetails details, int row, int col) {
    setState(() {
      _dragStartRow = row;
      _dragStartCol = col;
      _currentSelection = [[row, col]];
    });
  }

  void _onCellHover(int row, int col) {
    if (_dragStartRow == null) return;
    final sr = _dragStartRow!, sc = _dragStartCol!;
    final dr = row - sr, dc = col - sc;

    List<List<int>> sel = [];
    if (dr == 0) {
      // horizontal
      final step = dc >= 0 ? 1 : -1;
      for (int c = sc; c != col + step; c += step) { sel.add([sr, c]); }
    } else if (dc == 0) {
      // vertical
      final step = dr >= 0 ? 1 : -1;
      for (int r = sr; r != row + step; r += step) { sel.add([r, sc]); }
    } else if (dr.abs() == dc.abs()) {
      // diagonal
      final sr2 = dr >= 0 ? 1 : -1, sc2 = dc >= 0 ? 1 : -1;
      for (int i = 0; i <= dr.abs(); i++) { sel.add([sr + sr2 * i, sc + sc2 * i]); }
    } else {
      sel = [[sr, sc]];
    }
    setState(() => _currentSelection = sel);
  }

  void _onPanEnd() {
    if (_currentSelection.isEmpty) return;
    final word = _currentSelection.map((rc) => _grid[rc[0]][rc[1]]).join();
    final revWord = word.split('').reversed.join();

    if (_targetWords.contains(word) && !_foundWords.contains(word)) {
      _markFound(word);
    } else if (_targetWords.contains(revWord) && !_foundWords.contains(revWord)) {
      _markFound(revWord);
    }

    setState(() {
      _dragStartRow = null;
      _dragStartCol = null;
      _currentSelection = [];
    });
  }

  void _markFound(String word) {
    setState(() {
      _foundWords.add(word);
      _score += 50;
      for (final rc in _currentSelection) {
        _selectedCells[rc[0]][rc[1]] = true;
      }
    });
    if (_foundWords.length == _targetWords.length) {
      context.read<AppProvider>().recordGameScore('word_search', _score);
      Future.delayed(const Duration(milliseconds: 300), _showWin);
    }
  }

  void _showWin() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🔍', style: TextStyle(fontSize: 60)),
            const Text('Tous les mots trouvés !',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 12),
            Text('Score : $_score points',
                style: const TextStyle(color: AppTheme.primary, fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(child: OutlinedButton(
                onPressed: () { Navigator.pop(context); Navigator.pop(context); },
                style: OutlinedButton.styleFrom(side: const BorderSide(color: AppTheme.primary)),
                child: const Text('Quitter'),
              )),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(
                onPressed: () { Navigator.pop(context); setState(_initGame); },
                child: const Text('Rejouer'),
              )),
            ],
          ),
        ],
      ),
    );
  }

  bool _isCellSelected(int r, int c) =>
      _currentSelection.any((rc) => rc[0] == r && rc[1] == c);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mots Mêlés'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Text('$_score pts',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Word list
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: AppTheme.primary.withAlpha(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Mots à trouver :', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark, fontSize: 13)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: _targetWords.map((w) {
                    final found = _foundWords.contains(w);
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: found ? AppTheme.success : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: found ? AppTheme.success : Colors.grey.shade300),
                      ),
                      child: Text(w,
                          style: TextStyle(
                            color: found ? Colors.white : AppTheme.textDark,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            decoration: found ? TextDecoration.lineThrough : null,
                          )),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          // Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: GestureDetector(
                onPanEnd: (_) => _onPanEnd(),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: _gridSize,
                    mainAxisSpacing: 2,
                    crossAxisSpacing: 2,
                  ),
                  itemCount: _gridSize * _gridSize,
                  itemBuilder: (context, idx) {
                    final r = idx ~/ _gridSize, c = idx % _gridSize;
                    final letter = _grid[r][c];
                    final isSelected = _isCellSelected(r, c);
                    final isFound = _selectedCells[r][c];

                    Color bg = Colors.white;
                    Color textColor = AppTheme.textDark;
                    if (isFound) { bg = AppTheme.success; textColor = Colors.white; }
                    else if (isSelected) { bg = AppTheme.primary; textColor = Colors.white; }

                    return GestureDetector(
                      onPanStart: (d) => _onPanStart(d, r, c),
                      onPanUpdate: (_) => _onCellHover(r, c),
                      behavior: HitTestBehavior.opaque,
                      child: MouseRegion(
                        onEnter: (_) { if (_dragStartRow != null) _onCellHover(r, c); },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: Colors.grey.shade200, width: 0.5),
                          ),
                          child: Center(
                            child: Text(letter,
                                style: TextStyle(
                                  color: textColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                )),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('${_foundWords.length}/${_targetWords.length} mots trouvés',
                style: const TextStyle(color: AppTheme.textMedium, fontSize: 14)),
          ),
        ],
      ),
    );
  }
}
