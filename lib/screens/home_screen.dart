import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../services/storage_service.dart';
import '../theme/theme_controller.dart';
import '../widgets/flip_card.dart';
import 'manage_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StorageService _storage = StorageService();
  List<Flashcard> _flashcards = [];
  int _currentIndex = 0;
  bool _showAnswer = false;
  bool _loading = true;


  int _direction = 1;

  @override
  void initState() {
    super.initState();
    _loadCards();
  }

  Future<void> _loadCards() async {
    final cards = await _storage.loadFlashcards();
    setState(() {
      _flashcards = cards;
      _currentIndex = 0;
      _loading = false;
    });
  }

  void _next() {
    if (_flashcards.isEmpty) return;
    setState(() {
      _direction = 1;
      _currentIndex = (_currentIndex + 1) % _flashcards.length;
      _showAnswer = false;
    });
  }

  void _previous() {
    if (_flashcards.isEmpty) return;
    setState(() {
      _direction = -1;
      _currentIndex = (_currentIndex - 1 + _flashcards.length) % _flashcards.length;
      _showAnswer = false;
    });
  }

  void _toggleAnswer() => setState(() => _showAnswer = !_showAnswer);

  Future<void> _openManageScreen() async {
    final updated = await Navigator.push<List<Flashcard>>(
      context,
      MaterialPageRoute(
        builder: (_) => ManageScreen(flashcards: List.of(_flashcards)),
      ),
    );
    if (updated == null) return;

    await _storage.saveFlashcards(updated);
    setState(() {
      _flashcards = updated;
      _currentIndex = _flashcards.isEmpty
          ? 0
          : _currentIndex.clamp(0, _flashcards.length - 1);
      _showAnswer = false;
    });
  }

  IconData _themeIcon() {
    switch (ThemeController.instance.themeMode) {
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.dark:
        return Icons.dark_mode;
      case ThemeMode.system:
        return Icons.brightness_auto;
    }
  }

  PopupMenuItem<ThemeMode> _themeMenuItem(
    ThemeMode mode,
    String label,
    IconData icon,
  ) {
    final isSelected = ThemeController.instance.themeMode == mode;
    return PopupMenuItem(
      value: mode,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 12),
          Text(label),
          if (isSelected) ...[
            const SizedBox(width: 16),
            const Icon(Icons.check, size: 18),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcard Quiz'),
        actions: [
          PopupMenuButton<ThemeMode>(
            icon: Icon(_themeIcon()),
            tooltip: 'Theme',
            onSelected: (mode) {
              ThemeController.instance.setThemeMode(mode);
              setState(() {});
            },
            itemBuilder: (context) => [
              _themeMenuItem(ThemeMode.system, 'System', Icons.brightness_auto),
              _themeMenuItem(ThemeMode.light, 'Light', Icons.light_mode),
              _themeMenuItem(ThemeMode.dark, 'Dark', Icons.dark_mode),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.edit_note),
            tooltip: 'Manage Flashcards',
            onPressed: _openManageScreen,
          ),
        ],
      ),
      body: _flashcards.isEmpty ? _buildEmptyState() : _buildStudyView(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.style_outlined, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            const Text(
              'No flashcards yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add your first flashcard to start studying.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _openManageScreen,
              icon: const Icon(Icons.add),
              label: const Text('Add Flashcard'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudyView() {
    final card = _flashcards[_currentIndex];
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              'Card ${_currentIndex + 1} of ${_flashcards.length}',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: 3 / 2,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 380),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    layoutBuilder: (currentChild, previousChildren) => Stack(
                      alignment: Alignment.center,
                      children: [
                        ...previousChildren,
                        if (currentChild != null) currentChild,
                      ],
                    ),
                    transitionBuilder: (child, animation) {
                      final childKey = child.key as ValueKey;
                      final isIncoming = childKey.value == card.id;
                      final slideTween = Tween<Offset>(
                        begin: Offset(isIncoming ? _direction * 1.0 : -_direction * 1.0, 0),
                        end: Offset.zero,
                      );
                      return ClipRect(
                        child: SlideTransition(
                          position: slideTween.animate(
                            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
                          ),
                          child: FadeTransition(opacity: animation, child: child),
                        ),
                      );
                    },
                    child: GestureDetector(
                      key: ValueKey(card.id),
                      onTap: _toggleAnswer,
                      child: FlipCard(
                        showAnswer: _showAnswer,
                        front: _buildCardFace(
                          label: 'QUESTION',
                          text: card.question,
                          color: colorScheme.primaryContainer,
                          onColor: colorScheme.onPrimaryContainer,
                        ),
                        back: _buildCardFace(
                          label: 'ANSWER',
                          text: card.answer,
                          color: colorScheme.secondaryContainer,
                          onColor: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: ElevatedButton.icon(
                key: ValueKey(_showAnswer),
                onPressed: _toggleAnswer,
                icon: Icon(_showAnswer ? Icons.visibility_off : Icons.visibility),
                label: Text(_showAnswer ? 'Hide Answer' : 'Show Answer'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton.icon(
                  onPressed: _previous,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Previous'),
                ),
                OutlinedButton.icon(
                  onPressed: _next,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Next'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardFace({
    required String label,
    required String text,
    required Color color,
    required Color onColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: onColor.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: onColor,
            ),
          ),
        ],
      ),
    );
  }
}
