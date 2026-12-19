import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed

abstract class UserModel with _$UserModel{
  const factory UserModel({
    required String login,
    required int id,
    required String node_id,
    required String avatar_url,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);


}

// this is similar as like todo list for models but calll the api