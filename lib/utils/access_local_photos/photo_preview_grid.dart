import 'package:auto_route/auto_route.dart';
import 'package:avatar_upload/utils/access_local_photos/access_local_photos.dart';
import 'package:avatar_upload/bloc_manager/user_operator_bloc.dart';
import 'package:avatar_upload/bloc_manager/user_operator_events.dart';
import 'package:avatar_upload/routes/app_router.dart';
import 'package:avatar_upload/routes/app_router.gr.dart';
import 'package:avatar_upload/summary.dart';
import 'package:provider/provider.dart';

class PhotoPreviewGrid extends StatefulWidget{
  final int index;
  //final Image image;

  const PhotoPreviewGrid({
    super.key,
    required this.index,
  });

  @override
  State<StatefulWidget> createState() => PhotoPreviewGridState();
}

class PhotoPreviewGridState extends State<PhotoPreviewGrid>{
  final _photoManager = AccessLocalPhotos();

  @override
  Widget build(BuildContext context) {
    final int _index = widget.index;

    return GestureDetector(
      onTap: (){
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(" click $_index photo"),
              duration: Duration(seconds: 1),
            ));
          //_photoManager.pickImageFromGallery();
        //AutoRouter.of(context).push(const CropperRoute());
      },
      child: Container(
        child: Text("   photo - ${widget.index}"),
        decoration: BoxDecoration(
            border: Border.all(width: 1,color: Colors.blueAccent)
        ),
      ),
    );
  }
}