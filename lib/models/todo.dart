class Todo {
  final String id;
  final String judul;
  final bool selesai;
  final String datetime; 

  Todo({
    required this.id,
    required this.judul,
    required this.selesai,
    required this.datetime,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      judul: json['judul'],
      selesai: json['selesai'],
      datetime: json['datetime'] ?? DateTime.now().toIso8601String(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'judul': judul,
      'selesai': selesai,
      'datetime': datetime,
    };
  }
}
