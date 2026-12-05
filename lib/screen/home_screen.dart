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

final switchprovide = StateProvider<bool>((ref) {
  return false;
});

// ==> this is for stateful widget -- stateless and statefull work some bs lifecycle need hoti (initalstate, dispose etc)
class HomeScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    debugPrint("HomeScreen build");

    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        leading: Icon(Icons.notification_add),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // the consumer widget is build specific widgets. ==>> counter app
          Consumer(
            builder: (context, ref, child) {
              final simplecounter = ref.watch(counter);
              debugPrint("build $simplecounter");
              return Center(child: Text(simplecounter.toString()));
            },
          ),

          // ==>> switch
          Consumer(
            builder: (context, ref, child) {
              final simpleswitch = ref.watch(switchprovide);
              debugPrint("build 3");
              return Switch(
                value: simpleswitch,
                onChanged: (value) {
                  ref.read(switchprovide.notifier).state =
                      value; // notifier is mainly to help to change the values.
                },
              );
            },
          ),

          // counter value btn which is change the value of counter.
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  ref.read(counter.notifier).state--; // notifier is mainly to help to change the values.
                },
                child: const Text("-"),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  ref.read(counter.notifier).state++; // notifier is mainly to help to change the values.
                },
                child: const Text("+"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// class HomeScreen extends ConsumerWidget {
//   const new({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     debugPrint("HomeScreen build");

//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Home"),
//         leading: Icon(Icons.notification_add),
//       ),

//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           // the consumer widget is build specific widgets. ==>> counter app
//           Consumer(
//             builder: (context, ref, child) {
//               final simplecounter = ref.watch(counter);
//               debugPrint("build $simplecounter");
//               return Center(child: Text(simplecounter.toString()));
//             },
//           ),

//           // ==>> switch
//           Consumer(
//             builder: (context, ref, child) {
//               final simpleswitch = ref.watch(switchprovide);
//               debugPrint("build 3");
//               return Switch(
//                 value: simpleswitch,
//                 onChanged: (value) {
//                   ref.read(switchprovide.notifier).state =
//                       value; // notifier is mainly to help to change the values.
//                 },
//               );
//             },
//           ),

//           // counter value btn which is change the value of counter.
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               ElevatedButton(
//                 onPressed: () {
//                   ref.read(counter.notifier).state--; // notifier is mainly to help to change the values.
//                 },
//                 child: const Text("-"),
//               ),
//               const SizedBox(width: 20),
//               ElevatedButton(
//                 onPressed: () {
//                   ref.read(counter.notifier).state++; // notifier is mainly to help to change the values.
//                 },
//                 child: const Text("+"),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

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
