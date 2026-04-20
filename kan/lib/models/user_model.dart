class AppUser {
  final int id;
  final String username;
  final String email;
  final DateTime createdAt;

  const AppUser({
    required this.id,
    required this.username,
    required this.email,
    required this.createdAt,
  });

  factory AppUser.fromMap(Map<String, dynamic> m) => AppUser(
        id: m['id'] as int,
        username: m['username'] as String,
        email: (m['email'] as String?) ?? '',
        createdAt: DateTime.parse(m['created_at'] as String),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'username': username,
        'email': email,
        'created_at': createdAt.toIso8601String(),
      };
}
