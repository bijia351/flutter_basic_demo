import 'package:flutter_demo_03/features/database/data/datasources/local/app_database.dart';
import 'package:flutter_demo_03/features/database/data/datasources/local/todo_local_datasource.dart';
import 'package:flutter_demo_03/features/database/data/repositories/todo_repository_impl.dart';
import 'package:flutter_demo_03/features/database/domain/repositories/todo_repository.dart';
import 'package:flutter_demo_03/features/database/domain/usecases/create_todo_usecase.dart';
import 'package:flutter_demo_03/features/database/domain/usecases/delete_todo_usecase.dart';
import 'package:flutter_demo_03/features/database/domain/usecases/get_todos_usecase.dart';
import 'package:flutter_demo_03/features/database/domain/usecases/update_todo_usecase.dart';
import 'package:flutter_demo_03/features/database/presentation/controllers/todos_controller.dart';
import 'package:get/get.dart';

class TodosBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AppDatabase.instance);
    Get.lazyPut<TodoLocalDataSource>(() => TodoLocalDataSourceImpl(Get.find()));
    Get.lazyPut<TodoRepository>(() => TodoRepositoryImpl(Get.find()));
    Get.lazyPut(() => GetTodosUsecase(Get.find()));
    Get.lazyPut(() => CreateTodoUsecase(Get.find()));
    Get.lazyPut(() => UpdateTodoUsecase(Get.find()));
    Get.lazyPut(() => DeleteTodoUsecase(Get.find()));
    Get.lazyPut(() => TodosController(Get.find(), Get.find(), Get.find(), Get.find()));
  }
}
