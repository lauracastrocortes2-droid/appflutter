class User {
  final int? id;
  final String username;
  final String email;
  final String password;

  User({
    this.id,
    required this.username,
    required this.email,
    required this.password,
  });

  // 🔥 Convertir JSON (DB → OBJETO)
  factory User.fromMap(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      password: json['password'],
    );
  }

  // 🔥 Convertir OBJETO → JSON (para DB)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'password': password,
    };
  }

  // 🔥 Para debug (ver datos fácil en consola)
  @override
  String toString() {
    return 'User(id: $id, username: $username, email: $email)';
  }
}
