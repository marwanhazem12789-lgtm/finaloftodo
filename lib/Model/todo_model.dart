class TodoModel {
  List<dynamic>data;
  TodoModel({required this.data});
  factory  TodoModel.fromJson(Map<String , dynamic>Json){
    return TodoModel(data: Json["todoList"]);
  }
}  