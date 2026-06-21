import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import 'edit_flashcard_screen.dart';

class ManageScreen extends StatefulWidget {
  final List<Flashcard> flashcards;

  const ManageScreen({super.key, required this.flashcards});

  @override
  State<ManageScreen> createState() => _ManageScreenState();
}

class _ManageScreenState extends State<ManageScreen> {
  late List<Flashcard> _flashcards;

  @override
  void initState() {
    super.initState();
    _flashcards = List.of(widget.flashcards);
  }

  Future<void> _addOrEdit({Flashcard? existing}) async {
    final result = await Navigator.push<Flashcard>(
      context,
      MaterialPageRoute(
        builder: (_) => EditFlashcardScreen(flashcard: existing),
      ),
    );
    if (result == null) return;

    setState(() {
      if (existing != null) {
        final index = _flashcards.indexWhere((f) => f.id == existing.id);
        if (index != -1) _flashcards[index] = result;
      } else {
        _flashcards.add(result);
      }
    });
  }

  void _confirmDelete(Flashcard card) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete flashcard?'),
        content: Text(card.question),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _flashcards.removeWhere((f) => f.id == card.id);
              });
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _exit() => Navigator.pop(context, _flashcards);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _exit();
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Manage Flashcards'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _exit,
          ),
        ),
        body: _flashcards.isEmpty
            ? const Center(child: Text('No flashcards yet. Tap + to add one.'))
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: _flashcards.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final card = _flashcards[index];
                  return Card(
                    elevation: 0,
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      title: Text(
                        card.question,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        card.answer,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit_outlined),
                            onPressed: () => _addOrEdit(existing: card),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => _confirmDelete(card),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _addOrEdit(),
          icon: const Icon(Icons.add),
          label: const Text('Add'),
        ),
      ),
    );
  }
}
