import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpodexample/model/user_model.dart';

part 'user_provider.g.dart';

final dio = Dio(); // the dio help to handle the api's and get the in future teams.

@riverpod

Future<List<UserModel>> getUserdetial(Ref ref) async {
  var response = await dio.get("https://api.github.com/users");
  
  // all data in the form of JSON but we need to convert the data in the form of models.
  List<UserModel> users = [

    // the convert the JSON --> Model
    for(var item in response.data) UserModel.fromJson(item)
  ];

  return users;
}

