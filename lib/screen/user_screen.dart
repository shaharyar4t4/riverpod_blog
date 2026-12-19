import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpodexample/provider/user_provider.dart';
import 'package:riverpodexample/screen/todo_screen.dart';

class UserScreen extends ConsumerWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userdetial = ref.watch(getUserdetialProvider);
    return Scaffold(
      appBar: AppBar(title: const Text("User List")),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(12),
          child: switch (userdetial) {
            // the value (the data is come in the form of model data)
            // CALL THE API IN DATA IN API RESULT
            AsyncData(:final value) => ListView.builder(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(), // scroll the widget
              itemCount: value.length,
              itemBuilder: (context, index) => ListTile(
                leading: value[index].avatar_url != null
                    ? CircleAvatar(
                        backgroundImage: NetworkImage(value[index].avatar_url!),
                      )
                    : const Icon(Icons.person),
                title: Text(value[index].login, style: TextStyle(fontSize: 15)),
                subtitle: Text(
                  value[index].node_id,
                  style: TextStyle(fontSize: 15),
                ),
              ),
            ),

            AsyncError(:final error) => showSnakeBar(context),

            _ => const Center(child: CircularProgressIndicator()),
          },
        ),
      ),
    );
  }
}
