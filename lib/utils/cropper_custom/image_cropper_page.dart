import 'dart:io';
import 'dart:ui' as ui;
// import 'package:provider/provider.dart';
// import 'package:auto_route/auto_route.dart';
// import 'package:avatar_upload/bloc_manager/user_operator_bloc.dart';
// import 'package:avatar_upload/bloc_manager/user_operator_events.dart';
// import 'package:avatar_upload/main.dart';
import 'package:auto_route/auto_route.dart';
import 'package:avatar_upload/bloc_manager/user_operator_bloc.dart';
import 'package:avatar_upload/bloc_manager/user_operator_events.dart';
import 'package:avatar_upload/routes/app_router.gr.dart';
import 'package:image/image.dart' as img;
import 'dart:async';
import 'dart:typed_data';
import 'package:avatar_upload/utils/access_local_photos/access_local_photos.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

/// 自定义裁剪页面
class ImageCropperPage extends StatefulWidget {
  final manager = AccessLocalPhotos(); // 图像处理管理类 - 单例类
  final File originalFile;

  ImageCropperPage({super.key, required this.originalFile});

  @override
  State<ImageCropperPage> createState() => _ImageCropperPageState();
}

class _ImageCropperPageState extends State<ImageCropperPage> {
  final _bloc = UserOperatorBloc();
  static const double _minCropSize = 80;

  ui.Image? _srcImage; // 解码后的原图（用于获取尺寸）
  Rect _cropRect = const Rect.fromLTWH(50, 50, 200, 200); // 裁剪区域
  Offset _dragStart = Offset.zero; // 拖拽起点
  String? _resizingHandle ; // 当前拖拽点

  double _previewImgW = 0; // 图片在屏幕上的显示宽度（contain后）
  double _previewImgH = 0; // 图片在屏幕上的显示高度（contain后）
  double _imgScale = 0; // 原图/预览的缩放比例（原图像素 = 预览尺寸 × 该值）
  Offset _imgScreenOffset = Offset.zero; // 图片在屏幕上的偏移（居中留白导致）
  final double _fixedCropSize = 300; // 裁剪框固定尺寸（屏幕逻辑像素）

  // File? photo;

  @override
  void initState() {
    super.initState();
    _loadImage();
    _resetState();
  }

  // 重置状态
  void _resetState() {
    setState(() {
      _srcImage = null;
      _cropRect = const Rect.fromLTWH(50, 50, 200, 200);
      _dragStart = Offset.zero;
      _resizingHandle = null;
      _previewImgW = 0;
      _previewImgH = 0;
      _imgScale = 0;
      _imgScreenOffset = Offset.zero;
      // photo = null;
    });
  }

  /// 加载原图并解码（获取真实像素尺寸）
  Future<void> _loadImage() async {
    // 压缩二进制 -> Image 矩阵
    final Uint8List bytes = await widget.originalFile.readAsBytes();
    final ui.Image image = await _decodeImage(bytes);

    setState(() {
      _srcImage = image;

      // 1. 获取屏幕尺寸（逻辑像素）
      final double screenW = MediaQuery.of(context).size.width;
      final double screenH = MediaQuery.of(context).size.height;

      // 2. 计算contain模式下图片的预览尺寸（等比缩放，完全显示在屏幕）
      final double imgRatio = image.width / image.height;
      final double screenRatio = screenW / screenH;
      if (imgRatio > screenRatio) {
        _previewImgW = screenW * 0.9; // 留10%边距，避免贴边
        _previewImgH = _previewImgW / imgRatio;
      } else {
        _previewImgH = screenH * 0.9;
        _previewImgW = _previewImgH * imgRatio;
      }

      // 3. 计算缩放比例（原图像素 = 预览尺寸 × 该值）
      _imgScale = image.width / _previewImgW;

      // 4. 计算图片在屏幕上的偏移（居中显示导致的留白）
      _imgScreenOffset = Offset(
        (screenW - _previewImgW) / 2, // 水平居中偏移
        (screenH - _previewImgH) / 2, // 垂直居中偏移
      );

      // 5. 裁剪框固定在屏幕中心（屏幕坐标系）
      final double cropLeft = (screenW - _fixedCropSize) / 2;
      final double cropTop = (screenH - _fixedCropSize) / 2;
      _cropRect = Rect.fromLTWH(
        cropLeft,
        cropTop,
        _fixedCropSize,
        _fixedCropSize,
      );
    });
  }

  /// 封装 decodeImageFromList 为 Future
  Future<ui.Image> _decodeImage(Uint8List bytes) {
    final Completer<ui.Image> completer = Completer();
    // 正确调用：2 个参数（字节数据 + 回调函数）
    ui.decodeImageFromList(bytes, (ui.Image img) {
      completer.complete(img);
    });
    return completer.future;
  }

  /// 处理裁剪框拖拽
  void _onPanStart(DragStartDetails details) {
    _dragStart = details.localPosition;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_srcImage == null) return;
    setState(() {
      final Offset delta = details.localPosition - _dragStart;
      _cropRect = _cropRect.translate(delta.dx, delta.dy);
      _dragStart = details.localPosition;

      // 限制裁剪框不超出图片范围
      _cropRect = Rect.fromLTWH(
        _cropRect.left.clamp(0, _srcImage!.width - _cropRect.width),
        _cropRect.top.clamp(0, _srcImage!.height - _cropRect.height),
        _cropRect.width,
        _cropRect.height,
      );
    });
  }

  void _onPanEnd(DragEndDetails details){
    _resizingHandle = null;
  }

  /// 处理裁剪框边界移动
  void _onResizeStart(DragStartDetails details , String handle){
    _dragStart = details.localPosition;
    _resizingHandle = handle;
  }

  void _onResizeUpdate(DragUpdateDetails details){
    if(_srcImage == null || _resizingHandle == null) return;

    setState(() {
      final Offset delta = details.localPosition - _dragStart;
      Rect newCropRect = _cropRect;

      switch (_resizingHandle) {
      // 拖拽右下角：调整宽高（仅扩展/缩小，不移动左上角）
        case 'bottomRight':
          newCropRect = Rect.fromLTWH(
            _cropRect.left,
            _cropRect.top,
            // 限制宽度≥最小尺寸，且不超出原图右边界
            (_cropRect.width + delta.dx).clamp(
              _minCropSize,
              _srcImage!.width - _cropRect.left,
            ),
            // 限制高度≥最小尺寸，且不超出原图下边界
            (_cropRect.height + delta.dy).clamp(
              _minCropSize,
              _srcImage!.height - _cropRect.top,
            ),
          );
          break;

      // 拖拽左上角：同时调整位置和宽高（对称缩小/扩展）
        case 'topLeft':
          final newLeft = (_cropRect.left + delta.dx).clamp(
              0.0, _cropRect.right - _minCropSize);
          final newTop = (_cropRect.top + delta.dy).clamp(
              0.0, _cropRect.bottom - _minCropSize);
          newCropRect = Rect.fromLTWH(
            newLeft,
            newTop,
            // 宽高 = 原右下角坐标 - 新左上角坐标（保证不小于最小尺寸）
            (_cropRect.right - newLeft).clamp(
                _minCropSize, _srcImage!.width - newLeft),
            (_cropRect.bottom - newTop).clamp(
                _minCropSize, _srcImage!.height - newTop),
          );
          break;

      // 可扩展：右上角、左下角、上下左右边的调整逻辑
      }

      // 更新裁剪框，并重置拖拽起点
      _cropRect = newCropRect;
      _dragStart = details.localPosition;
    });
  }

  /// 执行裁剪并返回结果
  Future<void> _confirmCrop() async {
    if (_srcImage == null) return;

    // 1. 计算裁剪框相对于图片预览区域的坐标（减去图片的屏幕偏移）
    final double previewCropLeft = _cropRect.left - _imgScreenOffset.dx;
    final double previewCropTop = _cropRect.top - _imgScreenOffset.dy;
    final double previewCropW = _cropRect.width;
    final double previewCropH = _cropRect.height;

    // 2. 边界校验：确保裁剪框在图片预览区域内
    final double validLeft = previewCropLeft.clamp(0.0, _previewImgW);
    final double validTop = previewCropTop.clamp(0.0, _previewImgH);
    final double validW = previewCropW.clamp(0.0, _previewImgW - validLeft);
    final double validH = previewCropH.clamp(0.0, _previewImgH - validTop);

    // 3. 映射到原图像素坐标（× 缩放比例）
    final int originalLeft = (validLeft * _imgScale).round();
    final int originalTop = (validTop * _imgScale).round();
    final int originalW = (validW * _imgScale).round();
    final int originalH = (validH * _imgScale).round();

    // 4. 调用image库裁剪原图像素矩阵
    final Uint8List bytes = await widget.originalFile.readAsBytes();
    final img.Image srcImg = img.decodeImage(bytes)!;
    final img.Image croppedImg = img.copyCrop(
      srcImg,
      x: originalLeft,
      y: originalTop,
      width: originalW,
      height: originalH,
    );

    // 5. 保存裁剪后的图片
    final Uint8List croppedBytes = Uint8List.fromList(img.encodeJpg(croppedImg));
    // 唯一标识：
    final String fileName = 'cropped_${DateTime.now().microsecondsSinceEpoch}.jpg';
    // 临时缓存：
    final String path = '${(await getTemporaryDirectory()).path}/$fileName';
    // 持久化数据：
    // final String path = '${(await getApplicationDocumentsDirectory()).path}/$fileName';
    final croppedFile = File(path);
    debugPrint(" file : ${croppedFile == null} $path ");

    await croppedFile.writeAsBytes(croppedBytes);

    if (croppedFile != null && mounted) {
      // photo = croppedFile;
      widget.manager.updateFile(croppedFile);
      widget.manager.getFile();

      debugPrint("图片路径：${croppedFile!.path}");
      debugPrint("图片字节：${await croppedFile!.readAsBytes()}");
      print("1");

      // 发送 - 头像上传更新事件
      // _bloc.add(AvatarUploadEvent(photo: croppedFile!));

      AutoRouter.of(context).popAndPush(ProfileHomeRoute()); // 返回
      // 可以拓展一个 预览 页面
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("自定义裁剪"),
        // actions: [
        //   TextButton(
        //     onPressed: _confirmCrop,
        //     child: const Text("完成", style: TextStyle(color: Colors.black)),
        //   ),
        // ],
      ),
      body: _srcImage == null
          ? const Center(child: CircularProgressIndicator())
          : InteractiveViewer(
        // 支持缩放图片
        minScale: 0.1,
        maxScale: 2.0,
        child: Stack(
          children: [
            // 显示原图
            Positioned(
              left: _imgScreenOffset.dx,
              top: _imgScreenOffset.dy,
              width: _previewImgW,
              height: _previewImgH,
              child: Image.file(
                widget.originalFile,
                width: _previewImgW,
                height: _previewImgH,
                fit: BoxFit.contain,
              ),
            ),
            //裁剪框
            Positioned(
              left: _cropRect.left,
              top: _cropRect.top,
              width: _cropRect.width,
              height: _cropRect.height,
              child: Stack(
                children: [
                  // 原有裁剪框边框
                  GestureDetector(
                    onPanStart: _onPanStart,
                    onPanUpdate: _onPanUpdate,
                    onPanEnd: _onPanEnd,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blue, width: 2),
                        color: Colors.transparent,
                      ),
                    ),
                  ),
                  // 1. 右下角控制点（核心：调整宽高）
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: GestureDetector(
                      onPanStart: (details) => _onResizeStart(details, 'bottomRight'),
                      onPanUpdate: _onResizeUpdate,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          //color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                  // 2. 左上角控制点（可选，对称调整）
                  Positioned(
                    left: 0,
                    top: 0,
                    child: GestureDetector(
                      onPanStart: (details) => _onResizeStart(details, 'topLeft'),
                      onPanUpdate: _onResizeUpdate,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          //color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                  // 可扩展：右上角、左下角控制点，逻辑类似
                ],
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: _confirmCrop,
        child: Center(child: Text("完成"),),
      ),
    );
  }
}