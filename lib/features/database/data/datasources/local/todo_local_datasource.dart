import 'package:flutter_demo_03/features/database/data/datasources/local/app_database.dart';
import 'package:flutter_demo_03/features/database/data/models/todo_model.dart';

abstract class TodoLocalDataSource {
  Future<List<TodoModel>> getTodos();
  Future<TodoModel> createTodo(TodoModel todo);
  Future<TodoModel> updateTodo(TodoModel todo);
  Future<void> deleteTodo(int id);
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  final AppDatabase _appDatabase;

  TodoLocalDataSourceImpl(this._appDatabase);

  @override
  Future<TodoModel> createTodo(TodoModel todo) async {
    final db = await _appDatabase.database;
    final id = await db.insert('todos', todo.toJson());
    return todo.copyWith(id: id);
  }

  @override
  Future<void> deleteTodo(int id) async {
    final db = await _appDatabase.database;
    await db.delete(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<List<TodoModel>> getTodos() async {
    final db = await _appDatabase.database;
    final maps = await db.query('todos');
    return List.generate(maps.length, (i) {
      return TodoModel.fromJson(maps[i]);
    });
  }

  @override
  Future<TodoModel> updateTodo(TodoModel todo) async {
    final db = await _appDatabase.database;
    await db.update(
      'todos',
      todo.toJson(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
    return todo;
  }
}
