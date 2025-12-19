import 'dart:io';

import 'package:avatar_upload/utils/access_local_photos/access_local_photos.dart';
import 'package:avatar_upload/bloc_manager/user_operator_bloc.dart';
import 'package:avatar_upload/bloc_manager/user_operator_events.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Camera extends StatefulWidget{
  const Camera({
    super.key
  });

  @override
  State<StatefulWidget> createState() => CameraState();
}

class CameraState extends State<Camera>{
  final cameraManager = AccessLocalPhotos();

  @override
  Widget build(BuildContext context) {
    final _bloc = context.read<UserOperatorBloc>();

    return GestureDetector(
      onTap: (){
        cameraManager.takePhoto(context);
      },
      child:  Container(
        child: const Center(
          child: Text(
            "📷",
            style: TextStyle(
                color: Colors.deepPurpleAccent,
                fontSize: 60
            ),
          ),
        )
      ),
    );
  }
}