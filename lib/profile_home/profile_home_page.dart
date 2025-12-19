import 'dart:io';

import 'package:auto_route/annotations.dart';
import 'package:avatar_upload/utils/access_local_photos/access_local_photos.dart';
import 'package:avatar_upload/utils/access_local_photos/camera.dart';
import 'package:avatar_upload/bloc_manager/user_operator_bloc.dart';
import 'package:avatar_upload/bloc_manager/user_operator_events.dart';
import 'package:avatar_upload/bloc_manager/user_operator_state.dart';
import 'package:avatar_upload/profile_information/profile_information.dart';
import 'package:avatar_upload/summary.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class ProfileHomePage extends StatefulWidget{
  const ProfileHomePage({
    super.key
  });

  @override
  State<StatefulWidget> createState() => ProfileHomePageState();
}

class ProfileHomePageState extends State<ProfileHomePage>{
  final imageManager = AccessLocalPhotos();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("个人主页"),),
      body: SingleChildScrollView(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 50,
            ),
            BlocBuilder<UserOperatorBloc,UserOperatorState>(
                builder: (context,state){
                  print('🔍 当前Bloc状态：${state.information.photo == null ? state.information.imagePath : state.information.photo!.path}');
                  return Center(
                    child: AvatartUpload(
                      width: 250,
                      height: 250,
                      imagePath: state.information.imagePath,
                      photo: state.information.photo,
                    ),
                  );
                }
            ),
            const SizedBox(
              height: 50,
            ),
            const SizedBox(
              child: Text(
                "点击头像上传照片",
                style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 20
                ),
              ),
            ),
            Camera()
          ],
        ),
      ),
    );
  }
}