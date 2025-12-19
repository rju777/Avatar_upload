import 'package:avatar_upload/utils/access_local_photos/photo_preview_grid.dart';
import 'package:avatar_upload/summary.dart';

class PhotoPreviewGrids extends StatefulWidget{
  const PhotoPreviewGrids({
    super.key
});

  @override
  State<StatefulWidget> createState() => PhotoPreviewGridsState();
}

class PhotoPreviewGridsState extends State<PhotoPreviewGrids>{
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 100,
          mainAxisExtent: 100,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10
        ),
      itemBuilder: ((context,index){
        return PhotoPreviewGrid(index: index);
      }),
      itemCount: 100,
    );
  }
}