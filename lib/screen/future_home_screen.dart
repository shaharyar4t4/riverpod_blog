import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpodexample/provider/future_provider.dart';

class FutureHomeScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final simplefutureprovider = ref.watch(futureProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Future Provider")),

      body: Center(
        child: simplefutureprovider.when(
          // when --> data (jo data aaya ga), error --> show the error , loading --> show the loading screen
          skipLoadingOnRefresh: false, // show loading issue ...
          data: (value) => ListView.builder(
            itemCount: value.length,
            itemBuilder: (context, index) {
              return Text(value[index].toString());
            },
          ),
          error: (error, stack) => Text(error.toString()),
          loading: () => CircularProgressIndicator(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.invalidate(futureProvider); // invalide data fetching..
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
