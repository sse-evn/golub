import 'package:golub/src/feature/app/presentation/pages/splash_page.dart';
import 'package:auto_route/auto_route.dart';
import 'package:golub/src/feature/auth/ui/auth.dart';
import 'package:flutter/material.dart';
import 'package:golub/src/feature/app/presentation/pages/launcher.dart';
import 'package:golub/src/feature/app/presentation/pages/temp_page.dart';
import 'package:golub/src/feature/communication/models/chat_dto.dart';
import 'package:golub/src/feature/communication/ui/pages/chat_page.dart';
import 'package:golub/src/feature/communication/ui/pages/chats_page.dart';
import 'package:golub/src/feature/communication/ui/pages/search_page.dart';
import 'package:golub/src/feature/friends/ui/pages/friends_page.dart';
import 'package:golub/src/feature/profile/ui/profile.dart';


part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: TempRoute.page), 
    
    ///
    /// Root
    /// 
    AutoRoute(
      page: LauncherRoute.page,
      initial: true,
      children: [
        AutoRoute(
          page: BaseChatsTab.page,
          children: [
            AutoRoute(page: ChatsRoute.page, initial: true)
          ],
        ),
        AutoRoute(
          page: BaseFriendsTab.page,
          children: [
            AutoRoute(page: FriendsRoute.page, initial: true)
          ],
        ),
        AutoRoute(
          page: BaseProfileTab.page,
          children: [
            AutoRoute(page: ProfileRoute.page, initial: true)
          ],
        ),
      ],
    ),

    ///
    /// Авторизация
    ///
    AutoRoute(page: LoginRoute.page),


    ///
    /// Чаты
    ///
    AutoRoute(page: ChatsRoute.page),
    AutoRoute(page: ChatRoute.page),
    AutoRoute(page: SearchRoute.page),


    ///
    /// Friends
    ///
    AutoRoute(page: FriendsRoute.page),

    ///
    /// Профиль
    ///
    AutoRoute(page: ProfileRoute.page),

  ];
}

///
/// Root
///
@RoutePage(name: 'BaseChatsTab')
class BaseChatsPage extends AutoRouter {
  const BaseChatsPage({super.key});
}

@RoutePage(name: 'BaseFriendsTab')
class BaseFriendsPage extends AutoRouter {
  const BaseFriendsPage({super.key});
}

@RoutePage(name: 'BaseProfileTab')
class BaseProfilePage extends AutoRouter {
  const BaseProfilePage({super.key});
}

