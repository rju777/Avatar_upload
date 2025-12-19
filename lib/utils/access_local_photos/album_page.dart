import 'package:auto_route/annotations.dart';
import 'package:avatar_upload/utils/access_local_photos/photo_preview_grids.dart';
import 'package:avatar_upload/summary.dart';

@RoutePage()
class AlbumPage extends StatefulWidget{
  const AlbumPage({
    super.key,
});

  @override
  State<StatefulWidget> createState() => AlbumPageState();
}

class AlbumPageState extends State<AlbumPage>{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),
      body: Center(
        child:PhotoPreviewGrids(),
      ),
    );
  }
}