import 'dart:io';

import 'package:equatable/equatable.dart';

/// 用户操作 - 抽象底层类
abstract class UserOperator extends Equatable{
  const UserOperator();

  @override
  List<Object> get props => [

  ];
}

/// 用户个人信息更新 - 抽象
abstract class ProfileInformationUpdate extends UserOperator{}

/// 上传头像 - 操作事件类
class AvatarUploadEvent extends ProfileInformationUpdate{
  //final String imagePath;
  final File? photo;

  AvatarUploadEvent({required this.photo});

  @override
  List<Object> get props => [photo!];
}