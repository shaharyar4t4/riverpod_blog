import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
// import 'package:riverpodexample/screen/home_screen.dart';
// import 'package:riverpodexample/screen/todo_screen.dart';
import 'package:riverpodexample/screen/user_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // providescope is help to manage the scopes
    // or ap na jitna bha provider create kiya hoga is ko manage karna kiya liya ProviderScope use hota ha..
    return ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: UserScreen()
      ),
    );
  }
}

// ref.read ==> is ko use karta ha just for read the version bs ik bar read karta ha but rebuild widget ko nhi karta ha..
// ref.watch ==> is ko use karta ha just for kesi widget ko rebuild karna
// ref.listen ==> is ko use karta ha just for side effect like snakebar and toast message etc..
