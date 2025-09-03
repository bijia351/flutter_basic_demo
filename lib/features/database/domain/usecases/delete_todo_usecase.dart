import 'package:flutter_demo_03/core/utils/result.dart';
import 'package:flutter_demo_03/features/database/domain/repositories/todo_repository.dart';

class DeleteTodoUsecase {
  final TodoRepository _repository;

  DeleteTodoUsecase(this._repository);

  Future<Result<void, Exception>> call(int id) {
    return _repository.deleteTodo(id);
  }
}
