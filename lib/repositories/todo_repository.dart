import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class TodoRepository {
  static const String baseUrl =
      "https://699068f0dcc9a4df204c9c36.mockapi.io/todos";

  Future<List<Todo>> getTodos() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Todo.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data");
    }
  }

  Future<void> tambahTodo(String judul, String datetime) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "judul": judul,
        "selesai": false,
        "datetime": datetime,
      }),
    );
  }

  Future<void> updateTodo(Todo todo) async {
    await http.put(
      Uri.parse("$baseUrl/${todo.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(todo.toJson()),
    );
  }

  Future<void> hapusTodo(String id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}
