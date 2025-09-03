import 'package:flutter_demo_03/core/utils/result.dart';
import 'package:flutter_demo_03/features/database/domain/entities/todo_entity.dart';

abstract class TodoRepository {
  Future<Result<List<TodoEntity>, Exception>> getTodos();
  Future<Result<TodoEntity, Exception>> createTodo(TodoEntity todo);
  Future<Result<TodoEntity, Exception>> updateTodo(TodoEntity todo);
  Future<Result<void, Exception>> deleteTodo(int id);
}
