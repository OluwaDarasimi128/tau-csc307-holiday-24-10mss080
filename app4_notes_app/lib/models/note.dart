/// Represents a note or task and its state.
class Note {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final bool isPinned;
  final bool isCompleted;

  const Note({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    this.isPinned = false,
    this.isCompleted = false,
  });

  Note copyWith({
    String? title,
    String? body,
    DateTime? timestamp,
    bool? isPinned,
    bool? isCompleted,
  }) {
    return Note(
      id: id,
      title: title ?? this.title,
      body: body ?? this.body,
      timestamp: timestamp ?? this.timestamp,
      isPinned: isPinned ?? this.isPinned,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'timestamp': timestamp.toIso8601String(),
      'isPinned': isPinned,
      'isCompleted': isCompleted,
    };
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isPinned: json['isPinned'] as bool? ?? false,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }
}
