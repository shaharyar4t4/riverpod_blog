import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo_model.freezed.dart'; // this is specific generate the freezed model
part 'todo_model.g.dart'; // the is specific generate the json structure

@freezed
abstract class TodoModel  with _$TodoModel{

  // the base structure of the models
  const factory TodoModel ({
    required int id,
    required String description,
    required bool completed
  }) = _TodoModel ;

  // the basic structure of any json will be genrate the specific files
  factory TodoModel.fromJson(Map<String, dynamic> json) => _$TodoModelFromJson(json);


}


// first you this line for genrate the provider and run command of build runner 

// dart run build_runner watch --delete-conflicting-outputs
// the command is auto build if some case changes to instance change