import 'dart:io';

import 'package:avatar_upload/bloc_manager/user_operator_events.dart';
import 'package:avatar_upload/bloc_manager/user_operator_state.dart';
import 'package:avatar_upload/profile_information/profile_information.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserOperatorBloc extends Bloc<ProfileInformationUpdate,UserOperatorState> {
  static final UserOperatorBloc _instance= UserOperatorBloc._internal();

  factory UserOperatorBloc() => _instance;

  UserOperatorBloc._internal() :super(
      UserOperatorState(
          information: ProfileInformation()
      )
  ) {
    on<AvatarUploadEvent>(_avatarUpload);
  }

  // 1.上传头像图片
  Future<void> _avatarUpload(
      AvatarUploadEvent event,
      Emitter<UserOperatorState> emit) async
  {
    if(event.photo != null) print('📩 接收到上传事件：${event.photo!.path}');
    else print("event is null ");
    final newState = state.copyWith(
        isUpdate: true,
        information: state.information.copyWith(event.photo)
    );
    emit(newState);
    print('📤 已更新状态：${newState.information.photo == null ? newState.information.imagePath : newState.information.photo!.path}');
  }

  // 外部调用，加入事件：
  void triggerAvatarUpload (File photo){
    add(AvatarUploadEvent(photo: photo));
  }
}