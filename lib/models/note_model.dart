class NoteModel {
  int? id;
  final String title;
  final String body;
  final DateTime createdAt;
  final int color;
  bool isCompleted;
  String? folderId;

  NoteModel({
    this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.color,
    this.isCompleted = false,
    this.folderId,
  });

  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      id: map['id'],
      title: map['title'],
      body: map['body'],
      createdAt: DateTime.parse(map['createdAt']),
      color: map['color'],
      isCompleted: map['isCompleted'] == 1,
      folderId: map['folderId'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id, // Will be null on insert
      'title': title,
      'body': body,
      'createdAt': createdAt.toIso8601String(),
      'color': color,
      'isCompleted': isCompleted ? 1 : 0,
      'folderId': folderId,
    };
  }

  NoteModel copyWith({
    int? id,
    String? title,
    String? body,
    DateTime? createdAt,
    int? color,
    bool? isCompleted,
    String? folderId,
  }) {
    return NoteModel(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      color: color ?? this.color,
      isCompleted: isCompleted ?? this.isCompleted,
      folderId: folderId ?? this.folderId,
    );
  }
}