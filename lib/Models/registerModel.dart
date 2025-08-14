// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class registerModel {
  final String username;
  final String password;
  final String email;
  registerModel({required this.username, required this.password,required this.email,});

  registerModel copyWith({
    String? username,
    String? password,
    String? email,
  }) {
    return registerModel(
      username: username ?? this.username,
      password: password ?? this.password,
      email: email ?? this.email,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
      'password': password,
      'email': email,
    };
  }

  factory registerModel.fromMap(Map<String, dynamic> map) {
    return registerModel(
      username: map['username'] as String,
      password: map['password'] as String,
      email: map['email'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory registerModel.fromJson(String source) => registerModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'registerModel(username: $username, password: $password, email: $email)';

  @override
  bool operator ==(covariant registerModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.username == username &&
      other.password == password &&
      other.email == email;
  }

  @override
  int get hashCode => username.hashCode ^ password.hashCode ^ email.hashCode;
}
