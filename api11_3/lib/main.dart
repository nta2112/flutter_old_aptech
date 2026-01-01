import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(TodoApp());
}

class Todo {
  final int id;
  String title;
  final bool completed;

  Todo({
    required this.id,
    required this.title,
    required this.completed,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      title: json['title'],
      completed: json['completed'],
    );
  }
}

class TodoApp extends StatefulWidget {
  @override
  _TodoAppState createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  late List<Todo> todos;

  @override
  void initState() {
    super.initState();
    fetchTodos();
  }

  Future<void> fetchTodos() async {
    final response = await http.get(Uri.parse('https://65efc45fead08fa78a50e7a0.mockapi.io/test/To-Do'));

    if (response.statusCode == 200) {
      final List<dynamic> responseData = json.decode(response.body);
      setState(() {
        todos = responseData.map((json) => Todo.fromJson(json)).toList();
      });
    } else {
      throw Exception('Failed to load todos');
    }
  }

  Future<void> addTodo() async {
    final response = await http.post(
      Uri.parse('https://65efc45fead08fa78a50e7a0.mockapi.io/test/To-Do'),
      body: json.encode({'title': 'New Todo', 'completed': false}),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 201) {
      fetchTodos(); // Load updated todo list
    }
  }

  Future<void> deleteTodo(int id) async {
    final response = await http.delete(Uri.parse('https://65efc45fead08fa78a50e7a0.mockapi.io/test/To-Do/1'));

    if (response.statusCode == 200) {
      fetchTodos(); // Load updated todo list
    }
  }

  Future<void> updateTodoStatus(int id, bool completed) async {
    final response = await http.put(
      Uri.parse('https://65efc45fead08fa78a50e7a0.mockapi.io/test/To-Do/1'),
      body: json.encode({'completed': completed}),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      fetchTodos(); // Load updated todo list
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Danh sách công việc'),
        ),
        body: todos == null
            ? Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  final todo = todos[index];
                  return Dismissible(
                    key: Key(todo.id.toString()), // Key để xác định Dismissible widget
                    direction: DismissDirection.startToEnd,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Icon(
                        Icons.delete,
                        color: Colors.white,
                      ),
                    ),
                    onDismissed: (direction) {
                      // Xóa công việc khi vuốt sang trái
                      deleteTodo(todo.id);
                    },
                    child: ListTile(
                      title: Text(todo.title),
                      trailing: Checkbox(
                        value: todo.completed,
                        onChanged: (bool? value) {
                          updateTodoStatus(todo.id, value!);
                        },
                      ),
                      onTap: () {
                        // Hiển thị dialog để sửa công việc
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text('Sửa công việc'),
                            content: TextField(
                              controller: TextEditingController(text: todo.title),
                              onChanged: (value) {
                                // Cập nhật tiêu đề
                                todo.title = value;
                              },
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text('Hủy'),
                              ),
                              TextButton(
                                onPressed: () {
                                  // Gọi API để cập nhật công việc
                                  Navigator.pop(context);
                                },
                                child: Text('Lưu'),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
        floatingActionButton: FloatingActionButton(
          onPressed: addTodo,
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
