import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/todo.dart';
import '../repositories/todo_repository.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final repo = TodoRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Tugas Mahasiswa"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, '/add');
          setState(() {}); 
        },
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Todo>>(
        future: repo.getTodos(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final todos = snapshot.data!;

          if (todos.isEmpty) {
            return const Center(child: Text("Belum ada tugas"));
          }

          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];

              
              DateTime? dateTime;
              try {
                dateTime = DateTime.parse(todo.datetime);
              } catch (_) {
                dateTime = null;
              }

              return ListTile(
                leading: Checkbox(
                  value: todo.selesai,
                  onChanged: (value) async {
                    final updatedTodo = Todo(
                      id: todo.id,
                      judul: todo.judul,
                      selesai: value ?? false,
                      datetime: todo.datetime,
                    );

                    await repo.updateTodo(updatedTodo);
                    setState(() {});
                  },
                ),
                title: Text(
                  todo.judul,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    decoration: todo.selesai
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
                subtitle: dateTime != null
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.access_time,
                                  size: 14, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                DateFormat('hh:mm a')
                                    .format(dateTime),
                                style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey),
                              ),
                              const SizedBox(width: 12),
                              const Icon(Icons.calendar_today,
                                  size: 14, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                DateFormat('dd/MM/yy')
                                    .format(dateTime),
                                style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey),
                              ),
                            ],
                          ),
                        ],
                      )
                    : const Text(
                        "Tanggal tidak tersedia",
                        style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey),
                      ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete,
                      color: Colors.red),
                  onPressed: () async {
                    await repo.hapusTodo(todo.id);
                    setState(() {});
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
