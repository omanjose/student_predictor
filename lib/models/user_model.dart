class User {
  int? id;
  String email;
  String passwordHash; // store hash

  User({this.id, required this.email, required this.passwordHash});

  Map<String, dynamic> toMap() => {
    'id': id,
    'email': email,
    'passwordHash': passwordHash,
  };

  factory User.fromMap(Map<String, dynamic> m) => User(
    id: m['id'] as int?,
    email: m['email'] as String,
    passwordHash: m['passwordHash'] as String,
  );
}
