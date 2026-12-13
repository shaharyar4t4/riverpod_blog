import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpodexample/provider/counter_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //  print('--> build again');
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        leading: IconButton.filled(onPressed: () {}, icon: Icon(Icons.add)),
      ),

      body: Center(
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            // Text(
            //   simpleprovide.toString(),
            //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            // ),

            Consumer(
              builder: (context, ref, child) {
                final simpleprovide = ref.watch(counterProvider);
                // print("build 2");
                return Text(
                  simpleprovide.toString(),
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                );
              },
            ),

            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    ref.read(counterProvider.notifier).increament();
                  },
                  child: Text('+'),
                ),
                ElevatedButton(
                  onPressed: () {
                    ref.read(counterProvider.notifier).decreament();
                  },
                  child: Text('-'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
