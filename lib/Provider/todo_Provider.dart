import 'package:finaloftodo/Model/todo_model.dart';
import 'package:finaloftodo/Service/todo_Service.dart';
import 'package:material_ui/material_ui.dart';

class TodoProvider extends ChangeNotifier {
  TodoModel? todomodel;
  Future<void> getall() async {
    todomodel = await TodoService.getall();
    notifyListeners();
  }

  Future<void> Create({required String task}) async {
    await TodoService.createtask(task: task);
    await getall();
    notifyListeners();
  }

  Future<void> Updatetask({required int id, required String task}) async {
    await TodoService.Updatetask(id: id, task: task);
    await getall();
    notifyListeners();
  }

  Future<void> deletetask({required int id}) async {
    await TodoService.deletetask(id: id);
    await getall();
    notifyListeners();
  }
}
