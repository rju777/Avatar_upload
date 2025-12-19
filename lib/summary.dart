export 'package:flutter/material.dart';

// 个人主页：
export 'profile_home/profile_home_page.dart';
export 'profile_home/avatar_upload.dart';

// 路由配置：
export 'routes/app_router.dart';
export 'routes/app_router.gr.dart';

// 上传本地图片（相册+相机）：
export 'utils/access_local_photos/access_local_photos.dart';
export 'utils/access_local_photos/album_page.dart';
export 'utils/access_local_photos/camera.dart';
export 'utils/access_local_photos/cropper_page.dart';
export 'utils/access_local_photos/photo_preview_grid.dart';
export 'utils/access_local_photos/photo_preview_grids.dart';

// 状态管理：
export 'bloc_manager/user_operator_events.dart';
export 'bloc_manager/user_operator_state.dart';
export 'bloc_manager/user_operator_bloc.dart';

// 信息数据类：
export 'profile_information/profile_information.dart';

// 工具库：
//export 'dart:io';
export 'package:dio/dio.dart';
export 'package:provider/provider.dart';
//export 'package:image_cropper/image_cropper.dart';
export 'package:image_picker/image_picker.dart';
export 'package:auto_route/auto_route.dart';
