import 'package:flutter_demo_03/core/utils/result.dart';
import 'package:flutter_demo_03/features/database/domain/entities/todo_entity.dart';
import 'package:flutter_demo_03/features/database/domain/repositories/todo_repository.dart';

class UpdateTodoUsecase {
  final TodoRepository _repository;

  UpdateTodoUsecase(this._repository);

  Future<Result<TodoEntity, Exception>> call(TodoEntity todo) {
    return _repository.updateTodo(todo);
  }
}
