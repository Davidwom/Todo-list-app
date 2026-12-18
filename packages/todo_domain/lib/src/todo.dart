class Todo {
  const Todo({
    required this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    required this.createdAt,
  });

  final int? id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;

  Todo copyWith({int? id, String? title, String? description,
    bool? isCompleted, DateTime? createdAt}) => Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );

  Map<String, Object?> toMap() => {
    'id': id, 'title': title, 'description': description,
    'is_completed': isCompleted ? 1 : 0,
    'created_at': createdAt.toIso8601String(),
  };

  factory Todo.fromMap(Map<String, Object?> map) => Todo(
    id: map['id'] as int?,
    title: map['title'] as String,
    description: map['description'] as String? ?? '',
    isCompleted: (map['is_completed'] as int? ?? 0) == 1,
    createdAt: DateTime.parse(map['created_at'] as String),
  );
}
