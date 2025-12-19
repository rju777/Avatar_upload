import 'dart:io';
import 'dart:ui';

/// 用于个人信息管理 - 数据类
class ProfileInformation{
  final String imagePath = "assets/jpg-001.jpeg";
  File? photo;

  ProfileInformation copyWith(
      File? photo
      ){
    return ProfileInformation(photo: photo?? this.photo);
  }

  ProfileInformation({
    this.photo
});
}