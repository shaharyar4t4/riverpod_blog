import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:material_ui/material_ui.dart';

// ==> simple provider is genrater.. read only constant state..
// deleared the variable, provide start me null hota phir is me ko datatype assign karta ha.. phir is ko context provide karta ha like (ref)
//  final hello = Provider<String>((ref){
//     return 'Shaharyar';
//  });

//  final age = Provider<int>((ref){
//     return 26;
//  });

final counter = StateProvider<int>((ref) {
  return 0;
});

class HomeScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    debugPrint("HomeScreen build");

    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        leading: Icon(Icons.notification_add),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer(
            builder: (context, ref, child) {
              final simplecounter = ref.watch(counter);
              debugPrint("build $simplecounter");
              return Center(child: Text(simplecounter.toString()));
            },
          ),

          ElevatedButton(
            onPressed: () {
              ref
                  .read(counter.notifier)
                  .state++; // notifier is mainly to help to change the values.
            },
            child: const Text("+"),
          ),
        ],
      ),
    );
  }
}

// ===> this code implement for statefull widget..

// class HomeScreen extends ConsumerStatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   ConsumerState<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends ConsumerState<HomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final name = ref.watch(hello);  // --> watch means "to check the is any change in the provider"
//     final ages = ref.watch(age);
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Home"),
//         leading: Icon(Icons.notification_important),
//       ),

//       body: Column(
//         children: [
//           Text(name),  // <<--- add the name
//           Text(ages.toString()), // <<--- add the age
//           // const Text("0", style: TextStyle(color: Colors.black, fontSize: 20)),
//         ],
//       ),

//       // floatingActionButton: FloatingActionButton(
//       //   onPressed: () {},
//       //   child: Icon(Icons.add),
//       // ),
//     );
//   }
// }

// ===> this code implement for stateless widget..
// class HomeScreen extends ConsumerWidget {
//   const new({super.key});

//   @override
//   // widget ref ha main.dart me hum na --> providerscope ko define kiya ha
//   Widget build(BuildContext context, WidgetRef ref) {

//     final name = ref.watch(hello);  // --> watch means "to check the is any change in the provider"
//     final ages = ref.watch(age);
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Home"),
//         leading: Icon(Icons.notification_important),
//       ),

//       body: Column(
//         children: [
//           Text(name),  // <<--- add the name
//           Text(ages.toString()), // <<--- add the age
//           // const Text("0", style: TextStyle(color: Colors.black, fontSize: 20)),
//         ],
//       ),

//       // floatingActionButton: FloatingActionButton(
//       //   onPressed: () {},
//       //   child: Icon(Icons.add),
//       // ),
//     );
//   }
// }
