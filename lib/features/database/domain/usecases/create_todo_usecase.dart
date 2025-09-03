import 'package:flutter_demo_03/core/utils/result.dart';
import 'package:flutter_demo_03/features/database/domain/entities/todo_entity.dart';
import 'package:flutter_demo_03/features/database/domain/repositories/todo_repository.dart';

class CreateTodoUsecase {
  final TodoRepository _repository;

  CreateTodoUsecase(this._repository);

  Future<Result<TodoEntity, Exception>> call(TodoEntity todo) {
    return _repository.createTodo(todo);
  }
}
