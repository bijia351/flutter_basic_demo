class TodoEntity {
  final int? id;
  final String title;
  final bool completed;

  TodoEntity({
    this.id,
    required this.title,
    required this.completed,
  });

  TodoEntity copyWith({
    int? id,
    String? title,
    bool? completed,
  }) {
    return TodoEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
    );
  }
}
