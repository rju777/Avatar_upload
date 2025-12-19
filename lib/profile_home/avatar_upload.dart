import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:avatar_upload/utils/access_local_photos/access_local_photos.dart';
import 'package:avatar_upload/routes/app_router.gr.dart';
import 'package:avatar_upload/summary.dart';

class AvatartUpload extends StatefulWidget{
  final double width;
  final double height;
  final bool isCircle;
  final double radius;
  final File? photo;
  final String imagePath;

  const AvatartUpload({
    super.key,
    required this.width,
    required this.height,
    this.isCircle = true,
    this.radius = 25,
    this.photo,
    required this.imagePath
  });

  @override
  State<StatefulWidget> createState() => AvatarUploadState();
}

class AvatarUploadState extends State<AvatartUpload>{
  //final _defaultAvatar = Icons.perm_identity_sharp;

  @override
  Widget build(BuildContext context) {
    final _isUpload = widget.photo != null ;
    final _photoManager = AccessLocalPhotos();
        
    return GestureDetector(
      onTap: (){
        _photoManager.pickImageFromGallery(context);
        //AutoRouter.of(context).push(const AlbumRoute());
      },
      child: Container(
        key: Key(widget.imagePath ?? ''),
        width: widget.width,
        height: widget.height,
        decoration: widget.isCircle ? BoxDecoration(
            image: _isUpload ? DecorationImage(
                image: FileImage(widget.photo!),
              fit: BoxFit.cover,
            ) : DecorationImage(
                image: AssetImage(widget.imagePath),
              fit: BoxFit.cover,
            ),
            //color: Colors.blueGrey,
           shape: BoxShape.circle,
            //borderRadius: BorderRadius.circular(100),
            border: Border.all(width: 1,color: Colors.blueAccent)
        ) : BoxDecoration(
            image: _isUpload ? DecorationImage(
                image: FileImage(widget.photo!),
              fit: BoxFit.cover,
            ) : DecorationImage(
                image: AssetImage(widget.imagePath),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(widget.radius),
            border: Border.all(width: 1,color: Colors.blueAccent)
        ),
        // child: _isUpload ? Image.file(
        //     widget.photo!,
        //   width: 200,
        //   fit: BoxFit.cover,
        // )
        // : Image.asset(
        //     widget.imagePath,
        //   width: 200,
        //   fit: BoxFit.cover,
        // )
        // Icon(
        //     _defaultAvatar,
        //   size: 150,
        //   color: Colors.blueGrey,
        //   weight: 5,
        // ),
      ),
    );
  }
}