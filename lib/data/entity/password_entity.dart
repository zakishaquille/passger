class PasswordEntity {
  final int? id;
  final String title;
  final String username;
  final String password;
  final String category;
  final DateTime updatedAt;

  PasswordEntity({
    this.id,
    required this.title,
    required this.username,
    required this.password,
    required this.category,
    required this.updatedAt,
  });

  // Convert a PasswordEntity into a map. The keys must correspond to the
  // names of the columns in the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'username': username,
      'password': password,
      'category': category,
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  // Extract a PasswordEntity from a map.
  factory PasswordEntity.fromMap(Map<String, dynamic> map) {
    return PasswordEntity(
      id: map['id'] as int?,
      title: map['title'] as String,
      username: map['username'] as String,
      password: map['password'] as String,
      category: map['category'] as String,
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  PasswordEntity copyWith({
    int? id,
    String? title,
    String? username,
    String? password,
    String? category,
    DateTime? updatedAt,
  }) {
    return PasswordEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      username: username ?? this.username,
      password: password ?? this.password,
      category: category ?? this.category,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
