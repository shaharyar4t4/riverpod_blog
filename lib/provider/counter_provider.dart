import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'counter_provider.g.dart'; // this is genrate the file and provider.

@riverpod
class Counter extends _$Counter{

  @override
   int build() => 0; // start the count by 0

   void increament() => state++;

   void decreament() => state--;
    
}

// first you this line for genrate the provider and run command of build runner 

// dart run build_runner watch --delete-conflicting-outputs
// the command is auto build if some case changes to instance change