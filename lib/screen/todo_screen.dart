import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpodexample/model/todo_model.dart';
import 'package:riverpodexample/provider/todo_provider.dart';

class TodoScreen extends ConsumerWidget {
  TodoScreen({super.key});

  final TextEditingController input = TextEditingController(text: "");

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo Screen"), centerTitle: true),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(4),
        child: Column(
          children: [
            /// TEXTFIELD
            TextFormField(
              controller: input,
              decoration: InputDecoration(
                hintText: "Enter your todo",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),

              /// field submit when you entry press "SUBMISSION"
              onFieldSubmitted: (value) => {
                // CALL THE RIVERPOD "READ"
                ref
                    .read(todoProvider.notifier)
                    .addTodo(
                      TodoModel(
                        id: Random().nextInt(999),
                        description: value,
                        completed: false,
                      ),
                    ),
                // SHOW SNAKEBAR
                showSnakeBar(context),
                input.text = "", // when press entry emptry the textfield empty now
              },
            ),

            const SizedBox(height: 20),

            Consumer(
              builder: (context, ref, child) {
                final simpletodo = ref.watch(todoProvider);

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(), // scroll the widget
                  itemCount: simpletodo.length,
                  itemBuilder: (context, index) => ListTile(
                    // SHOW THE LINE ON TEXT
                    title: Text(
                      simpletodo[index].description,
                      style: simpletodo[index].completed
                          ? const TextStyle(
                              decoration: TextDecoration.lineThrough,
                            )
                          : null,
                    ),
                    // CHECKBOX LOGIC..
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: simpletodo[index].completed,
                          onChanged: (value) => ref
                              .read(todoProvider.notifier)
                              .toggleTodo(simpletodo[index].id, value!),
                        ),

                      // DELETE LOGIC....
                        IconButton(onPressed: (){
                          ref.read(todoProvider.notifier).removeTodo(simpletodo[index].id);

                          showSnakeBardelete(context);
                        }, icon: Icon(Icons.delete))
                      ],
                    ),
                  ),
                );
              },
            ),
            // Text("I am table")
          ],
        ),
      ),
    );
  }
}

// SNAKEBAR PROCESS
// call the feature of snakebar
showSnakeBar(BuildContext context) {
  return ScaffoldMessenger.of(context).showSnackBar(showbar);
}
showSnakeBardelete(BuildContext context) {
  return ScaffoldMessenger.of(context).showSnackBar(showbardelete);
}

// the snake bar show components

const showbar = SnackBar(
  content: Text(
    "Todo Added",
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  ),
);
const showbardelete = SnackBar(
  content: Text(
    "Todo Deleted",
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  ),
);
