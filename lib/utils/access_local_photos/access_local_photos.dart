import 'dart:io';

import 'package:avatar_upload/bloc_manager/user_operator_bloc.dart';
import 'package:avatar_upload/summary.dart';
import 'package:image_picker/image_picker.dart' as Picker;

class AccessLocalPhotos {
  final picker = ImagePicker();

  final _bloc = UserOperatorBloc();

  bool isChange = false;

  /// temp data
  XFile? _xFile ;
  File? _file;

  // 单例模式
  static final AccessLocalPhotos _instance = AccessLocalPhotos._internal();

  factory AccessLocalPhotos(){
    return _instance;
  }

  AccessLocalPhotos._internal(){
  }

  // String localCache(){
  //
  // }

  // 更新全局File：
  Future<void> getFile() async{
    if(_file != null && isChange){

      debugPrint("图片路径：${_file!.path}");
      debugPrint("图片字节：${await _file!.readAsBytes()}");

      _bloc.triggerAvatarUpload(_file!);

      // 重置 临时数据 & 状态标记位
      isChange = false;
      _xFile = null;
      _file = null;

      debugPrint("get file");
    }
  }

  // 外部修改 临时数据 的接口函数：
  void updateFile (File newFile){
    _file = newFile;
    isChange = true;
  }

  /// 基础API接口封装：
  // 1. 从相册选单张图
  Future<void> pickImageFromGallery(BuildContext context) async {
    final XFile? image = await picker.pickImage(
      source: Picker.ImageSource.gallery,
      maxWidth: 800,
      maxHeight: 800,
      imageQuality: 80,
    );
    _xFile = image;
    debugPrint("pick image successfully : ${image!=null}");

    if (image != null) {
      isChange = true;
      _file = File(_xFile!.path);
      debugPrint("图片路径：${image.path}");
      debugPrint("图片字节：${await image.readAsBytes()}");

      openPhotoEditor(context);
    }
    //getFile();

    return null;
  }

  // 2. 拍照
  Future<void> takePhoto(BuildContext context) async {
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    _xFile = photo;
    debugPrint("take photo successfully : ${photo!=null}");

    if(photo != null) {
      isChange = true;
      _file = File(_xFile!.path);
      debugPrint("图片路径：${photo.path}");
      debugPrint("图片字节：${await photo.readAsBytes()}");

      openPhotoEditor(context);
    }

  }

  // 3. 图像编辑（目前只实现了裁剪功能）
  Future<void> openPhotoEditor(BuildContext context) async{
    if(_file == null) {
      debugPrint(" ⚠️ 要编辑的图片未选择");
      return null;
    }

    AutoRouter.of(context).push(CropperRoute(file: _file!));
    // getFile();
    // 在CropperPage里实现getFile()逻辑 - ⚠️直接调用会产生延迟误差
  }
}