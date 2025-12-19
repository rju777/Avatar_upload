import 'dart:io';

import 'package:auto_route/annotations.dart';
import 'package:avatar_upload/summary.dart';
import 'package:avatar_upload/utils/cropper_custom/image_cropper_page.dart';

@RoutePage()
class CropperPage extends StatefulWidget{
  final File file;

  const CropperPage({
    super.key,
    required this.file
});

  @override
  State<StatefulWidget> createState() => CropperPageState();
}

class CropperPageState extends State<CropperPage>{

  @override
  Widget build(BuildContext context) {
    return ImageCropperPage(originalFile: widget.file);
  }
}