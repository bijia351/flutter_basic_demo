import 'package:flutter_demo_03/core/utils/result.dart';
import 'package:flutter_demo_03/features/database/domain/entities/todo_entity.dart';
import 'package:flutter_demo_03/features/database/domain/usecases/create_todo_usecase.dart';
import 'package:flutter_demo_03/features/database/domain/usecases/delete_todo_usecase.dart';
import 'package:flutter_demo_03/features/database/domain/usecases/get_todos_usecase.dart';
import 'package:flutter_demo_03/features/database/domain/usecases/update_todo_usecase.dart';
import 'package:get/get.dart';

class TodosController extends GetxController {
  final GetTodosUsecase _getTodosUsecase;
  final CreateTodoUsecase _createTodoUsecase;
  final UpdateTodoUsecase _updateTodoUsecase;
  final DeleteTodoUsecase _deleteTodoUsecase;

  TodosController(
    this._getTodosUsecase,
    this._createTodoUsecase,
    this._updateTodoUsecase,
    this._deleteTodoUsecase,
  );

  final todos = <TodoEntity>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTodos();
  }

  void fetchTodos() async {
    isLoading.value = true;
    final result = await _getTodosUsecase();
    if (result is Success<List<TodoEntity>, Exception>) {
      todos.value = result.value;
    } else if (result is Failure<List<TodoEntity>, Exception>) {
      Get.snackbar('Error', result.exception.toString());
    }
    isLoading.value = false;
  }

  void addTodo(String title) async {
    final newTodo = TodoEntity(title: title, completed: false);
    final result = await _createTodoUsecase(newTodo);
    if (result is Success<TodoEntity, Exception>) {
      fetchTodos();
    } else if (result is Failure<TodoEntity, Exception>) {
      Get.snackbar('Error', result.exception.toString());
    }
  }

  void updateTodo(TodoEntity todo) async {
    final result = await _updateTodoUsecase(todo);
    if (result is Success<TodoEntity, Exception>) {
      fetchTodos();
    } else if (result is Failure<TodoEntity, Exception>) {
      Get.snackbar('Error', result.exception.toString());
    }
  }

  void deleteTodo(int id) async {
    final result = await _deleteTodoUsecase(id);
    if (result is Success<void, Exception>) {
      fetchTodos();
    } else if (result is Failure<void, Exception>) {
      Get.snackbar('Error', result.exception.toString());
    }
  }
}
