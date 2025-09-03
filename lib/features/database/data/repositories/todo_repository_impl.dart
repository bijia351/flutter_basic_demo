import 'package:flutter_demo_03/core/utils/result.dart';
import 'package:flutter_demo_03/features/database/data/datasources/local/todo_local_datasource.dart';
import 'package:flutter_demo_03/features/database/data/models/todo_model.dart';
import 'package:flutter_demo_03/features/database/domain/entities/todo_entity.dart';
import 'package:flutter_demo_03/features/database/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDataSource _localDataSource;

  TodoRepositoryImpl(this._localDataSource);

  @override
  Future<Result<TodoEntity, Exception>> createTodo(TodoEntity todo) async {
    try {
      final todoModel = TodoModel.fromEntity(todo);
      final result = await _localDataSource.createTodo(todoModel);
      return Success(result);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }

  @override
  Future<Result<void, Exception>> deleteTodo(int id) async {
    try {
      await _localDataSource.deleteTodo(id);
      return Success(null);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }

  @override
  Future<Result<List<TodoEntity>, Exception>> getTodos() async {
    try {
      final result = await _localDataSource.getTodos();
      return Success(result);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }

  @override
  Future<Result<TodoEntity, Exception>> updateTodo(TodoEntity todo) async {
    try {
      final todoModel = TodoModel.fromEntity(todo);
      final result = await _localDataSource.updateTodo(todoModel);
      return Success(result);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }
}
