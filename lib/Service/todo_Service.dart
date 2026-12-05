import 'package:dio/dio.dart';
import 'package:finaloftodo/Model/todo_model.dart';

class TodoService {
  static Dio dio = Dio();
  static Future<TodoModel> getall() async {
    Response response = await dio.get(
      "https://mytodoapi.runasp.net/api/TodoItems/",
    );
    return TodoModel.fromJson(response.data);
  }

  static Future<void> createtask({required String task}) async {
    await dio.post(
      "https://mytodoapi.runasp.net/api/TodoItems/",
      data: {"title": task},
    );
  }

  static Future<void> Updatetask({
    required int id,
    required String task,
  }) async {
    await dio.put(
      "https://mytodoapi.runasp.net/api/TodoItems/${id}",
      data: {"title": task},
    );
  }

  static Future<void> deletetask({required int id}) async {
    await dio.delete("https://mytodoapi.runasp.net/api/TodoItems/${id}");
  }
}
