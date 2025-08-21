class AppUser { final int? id; final String username; final String password; final String role; AppUser({this.id, required this.username, required this.password, required this.role});
  Map<String, dynamic> toMap() => {'id': id, 'username': username, 'password': password, 'role': role};
  static AppUser fromMap(Map<String, dynamic> m) => AppUser(id: m['id'] as int?, username: m['username'] as String, password: m['password'] as String, role: m['role'] as String);
}
