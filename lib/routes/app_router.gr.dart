// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:io' as _i6;

import 'package:auto_route/auto_route.dart' as _i4;
import 'package:avatar_upload/utils/access_local_photos/album_page.dart' as _i1;
import 'package:avatar_upload/utils/access_local_photos/cropper_page.dart' as _i2;
import 'package:avatar_upload/profile_home/profile_home_page.dart' as _i3;
import 'package:avatar_upload/summary.dart' as _i5;

/// generated route for
/// [_i1.AlbumPage]
class AlbumRoute extends _i4.PageRouteInfo<void> {
  const AlbumRoute({List<_i4.PageRouteInfo>? children})
      : super(
          AlbumRoute.name,
          initialChildren: children,
        );

  static const String name = 'AlbumRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i1.AlbumPage();
    },
  );
}

/// generated route for
/// [_i2.CropperPage]
class CropperRoute extends _i4.PageRouteInfo<CropperRouteArgs> {
  CropperRoute({
    _i5.Key? key,
    required _i6.File file,
    List<_i4.PageRouteInfo>? children,
  }) : super(
          CropperRoute.name,
          args: CropperRouteArgs(
            key: key,
            file: file,
          ),
          initialChildren: children,
        );

  static const String name = 'CropperRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CropperRouteArgs>();
      return _i2.CropperPage(
        key: args.key,
        file: args.file,
      );
    },
  );
}

class CropperRouteArgs {
  const CropperRouteArgs({
    this.key,
    required this.file,
  });

  final _i5.Key? key;

  final _i6.File file;

  @override
  String toString() {
    return 'CropperRouteArgs{key: $key, file: $file}';
  }
}

/// generated route for
/// [_i3.ProfileHomePage]
class ProfileHomeRoute extends _i4.PageRouteInfo<void> {
  const ProfileHomeRoute({List<_i4.PageRouteInfo>? children})
      : super(
          ProfileHomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileHomeRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i3.ProfileHomePage();
    },
  );
}
