import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/note_store.dart';
import '../widgets/note_card.dart';
import 'note_editor.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.store});

  final NoteStore store;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Note> _notes = [];
  bool _loading = true;
  bool _saving = false;
  String? _error;
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadNotes() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final savedNotes = await widget.store.load();
      if (!mounted) return;
      setState(() {
        _notes = savedNotes;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load saved notes.';
        _loading = false;
      });
    }
  }

  Future<void> _persist(List<Note> updated) async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await widget.store.save(updated);
      if (!mounted) return;
      setState(() => _notes = updated);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save changes. Try again.')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _edit([Note? note]) async {
    if (_saving) return;
    final result = await Navigator.of(context)
        .push<Note>(MaterialPageRoute(builder: (_) => NoteEditor(note: note)));
    if (!mounted || result == null) return;
    final updated = note == null
        ? [..._notes, result]
        : _notes.map((item) => item.id == note.id ? result : item).toList();
    await _persist(updated);
  }

  Future<void> _delete(Note note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete note?'),
        content: Text('Delete “${note.title}”? This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('confirm_delete'),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;
    await _persist(_notes.where((item) => item.id != note.id).toList());
  }

  Future<void> _togglePin(Note note) async {
    await _replace(note.copyWith(isPinned: !note.isPinned));
  }

  Future<void> _toggleComplete(Note note) async {
    await _replace(note.copyWith(isCompleted: !note.isCompleted));
  }

  Future<void> _replace(Note note) async {
    await _persist(
      _notes.map((item) => item.id == note.id ? note : item).toList(),
    );
  }

  List<Note> get _visibleNotes {
    final query = _query.trim().toLowerCase();
    final result = _notes.where((note) {
      return note.title.toLowerCase().contains(query) ||
          note.body.toLowerCase().contains(query);
    }).toList();
    result.sort((first, second) {
      if (first.isPinned != second.isPinned) {
        return first.isPinned ? -1 : 1;
      }
      return second.timestamp.compareTo(first.timestamp);
    });
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final disabled = _saving || _loading || _error != null;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final completed = _notes.where((note) => note.isCompleted).length;
    final visible = _visibleNotes;
    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: const Text('Pocket Notes'),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(Icons.cloud_off_outlined, color: colors.primary),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('new_note'),
        onPressed: disabled ? null : () => _edit(),
        icon: const Icon(Icons.add),
        label: const Text('New note'),
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_error!),
                    TextButton(
                      onPressed: _loadNotes,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              )
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: colors.primaryContainer,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Stay organized.',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Your ideas and tasks, always available offline.',
                              style: TextStyle(
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              '${_notes.length} notes  •  $completed complete',
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        key: const Key('search_notes'),
                        controller: _searchController,
                        onChanged: (value) => setState(() => _query = value),
                        decoration: InputDecoration(
                          labelText: 'Search notes',
                          hintText: 'Search title or details',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: _query.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: 'Clear search',
                                  icon: const Icon(Icons.close),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _query = '');
                                  },
                                ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _query.trim().isEmpty ? 'All notes' : 'Results',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (_saving)
                            const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          if (!_saving)
                            Text(
                              '${visible.length}',
                              style: theme.textTheme.labelLarge,
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (visible.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Column(
                            children: [
                              Icon(
                                _query.trim().isEmpty
                                    ? Icons.notes_outlined
                                    : Icons.search_off_outlined,
                                size: 52,
                                color: colors.outline,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _query.trim().isEmpty
                                    ? 'No notes yet'
                                    : 'No matching notes',
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _query.trim().isEmpty
                                    ? 'Tap New note to get started.'
                                    : 'Try searching with a different word.',
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      for (final note in visible)
                        NoteCard(
                          note: note,
                          onEdit: disabled ? null : () => _edit(note),
                          onDelete: disabled ? null : () => _delete(note),
                          onPin: disabled ? null : () => _togglePin(note),
                          onComplete: disabled
                              ? null
                              : () => _toggleComplete(note),
                        ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
