import 'dart:convert';

import 'package:http/http.dart' as http;

class User {
  final String name;
  final String email;

  User({required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(name: json['name'], email: json['email']);
  }
}

Future<List<User>> fetchUsers() async {
  final url = Uri.parse('https://jsonplaceholder.typicode.com/users');
  final response = await http.get(url).timeout(const Duration(seconds: 15));

  if (response.statusCode != 200) {
    throw Exception('Could not load users');
  }

  final data = jsonDecode(response.body) as List;
  final users = <User>[];
  for (final item in data) {
    users.add(User.fromJson(item));
  }
  return users;
}
