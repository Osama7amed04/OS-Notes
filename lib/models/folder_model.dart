class FolderModel {
  final String id;
  String name;
  int colorHex;
  final DateTime createdAt;

  FolderModel({
    required this.id,
    required this.name,
    required this.colorHex,
    required this.createdAt,
  });

  factory FolderModel.fromMap(Map<String, dynamic> map) {
    return FolderModel(
      id: map['id'] as String,
      name: map['name'] as String,
      colorHex: map['colorHex'] as int,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'colorHex': colorHex,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}