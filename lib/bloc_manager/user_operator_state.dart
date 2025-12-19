import 'package:avatar_upload/profile_information/profile_information.dart';
import 'package:equatable/equatable.dart';

/// 用户操作基类
class UserOperatorState extends Equatable{
  final bool isUpdate ;
  final ProfileInformation information;

  const UserOperatorState({
    this.isUpdate = false,
    required this.information
});

  UserOperatorState copyWith({
    bool? isUpdate,
    ProfileInformation? information
  }) {
    return UserOperatorState(
        isUpdate: isUpdate ?? this.isUpdate,
        information: information ?? this.information
    );
  }

  @override
  List<Object> get props => [isUpdate,information];
}

class AvatorUploadState extends UserOperatorState{

  const AvatorUploadState({
    bool isUpdate = false,
    required ProfileInformation information
}):super(
    isUpdate: isUpdate,
    information: information
  );

  AvatorUploadState copyWith({
    bool? isUpdate,
    ProfileInformation? information
}) {
    return AvatorUploadState(
      isUpdate: isUpdate ?? this.isUpdate,
        information: information ?? this.information
    );
  }

  @override
  List<Object> get props => [super.props];
}


