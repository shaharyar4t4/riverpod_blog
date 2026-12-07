import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpodexample/provider/serach_provider.dart';

class SerachScreen extends ConsumerWidget {
  const SerachScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text("Counter App")),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            onChanged: (value) {
              ref.read(serachProvider.notifier).serach(value);

              // the system is working
              // seachprovide --> serach (string value) is me string value jo get read is ko show karva raha run time par
            },
          ),

          // consumer widget is help to build single specific widget building process
          Consumer(
            builder: (context, ref, child) {
              final simplesearch = ref.watch(serachProvider);
              return Text(simplesearch.search);
            },
          ),
          Consumer(
            builder: (context, ref, child) {
              final simpleswitch = ref.watch(serachProvider);
              // final simpleswitch = ref.watch((serachProvider).select((state) => state.ischange));  this is to check specific states like me agar is line likha ta ho tu upper wala state call nhi me is kiya saata kam karo ga not need to work other states
              // value ---> instial value
              //onChange --> get the update value
              return Switch(
                value: simpleswitch.ischange,
                onChanged: (value) {
                  ref.read(serachProvider.notifier).onChange(value);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
