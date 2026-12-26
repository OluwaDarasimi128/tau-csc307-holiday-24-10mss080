import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/note_store.dart';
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

  @override
  void initState() {
    super.initState();
    _loadNotes();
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

  @override
  Widget build(BuildContext context) {
    final disabled = _saving || _loading || _error != null;
    return Scaffold(
      appBar: AppBar(title: const Text('Pocket Notes')),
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
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  for (final note in _notes)
                    Card(
                      child: ListTile(
                        title: Text(note.title),
                        subtitle: Text(note.body),
                        onTap: _saving ? null : () => _edit(note),
                        trailing: IconButton(
                          onPressed: _saving ? null : () => _delete(note),
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Delete note',
                        ),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
