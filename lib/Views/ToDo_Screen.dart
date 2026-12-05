import 'package:finaloftodo/Provider/todo_Provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerObject = Provider.of<TodoProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "ToDayDo",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Consumer<TodoProvider>(
        builder: (context, value, child) {
          if (value.todomodel == null) {
            value.getall();
            return const Center(child: CircularProgressIndicator());
          }
          return Container(
            decoration: const BoxDecoration(color: Colors.teal),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListView.builder(
                  itemCount: value.todomodel!.data.length,
                  itemBuilder: (context, index) {
                    final data = value.todomodel!.data[index];
                    return Card(
                      elevation: 15,
                      child: ListTile(
                        title: Text(data["title"].toString()),
                        trailing: SizedBox(
                          width: 150,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                onPressed: () {
                                  value.deletetask(id: data["id"]);
                                },
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  final TextEditingController textt =
                                      TextEditingController(
                                        text: data["title"]?.toString() ?? "",
                                      );
                                  final GlobalKey<FormState> formkey =
                                      GlobalKey<FormState>();
                                  showModalBottomSheet(
                                    context: context,
                                    builder: (sheetContext) {
                                      return Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Text(
                                              "UpdateTask",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Form(
                                              key: formkey,
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  TextFormField(
                                                    validator: (val) {
                                                      if (val == null ||
                                                          val.isEmpty) {
                                                        return "title is required";
                                                      }
                                                      return null;
                                                    },
                                                    controller: textt,
                                                    decoration: InputDecoration(
                                                      label: const Text(
                                                        "title",
                                                      ),
                                                      border: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 15),
                                                  ElevatedButton(
                                                    style:
                                                        ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Colors.teal,
                                                        ),
                                                    onPressed: () async {
                                                      if (formkey.currentState!
                                                          .validate()) {
                                                        await value.Updatetask(
                                                          id: data["id"],
                                                          task: textt.text,
                                                        );
                                                       
                                                      
                                                      }
                                                    },
                                                    child: const Text(
                                                      "Update",
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          TextEditingController titleController = TextEditingController();
          GlobalKey<FormState> key = GlobalKey<FormState>();
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Create Task",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),

                  Form(
                    key: key,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: titleController,
                          decoration: InputDecoration(
                            label: Text("task title"),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                          ),
                          onPressed: () async {
                            if (key.currentState!.validate()) {
                              providerObject.Create(task: titleController.text);
                            }
                            Navigator.pop(context);
                          },
                          child: Text(
                            "AddTask",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
        backgroundColor: Colors.teal,
        shape: CircleBorder(),

        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
///////
}
