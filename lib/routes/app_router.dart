import 'package:avatar_upload/routes/app_router.gr.dart';
import 'package:avatar_upload/summary.dart';
import 'package:auto_route/auto_route.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter{

  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: ProfileHomeRoute.page ,initial: true),
    AutoRoute(page: AlbumRoute.page),
    AutoRoute(page: CropperRoute.page)
  ];
}