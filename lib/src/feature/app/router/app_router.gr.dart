// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [BaseChatsPage]
class BaseChatsTab extends PageRouteInfo<void> {
  const BaseChatsTab({List<PageRouteInfo>? children})
    : super(BaseChatsTab.name, initialChildren: children);

  static const String name = 'BaseChatsTab';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BaseChatsPage();
    },
  );
}

/// generated route for
/// [BaseFriendsPage]
class BaseFriendsTab extends PageRouteInfo<void> {
  const BaseFriendsTab({List<PageRouteInfo>? children})
    : super(BaseFriendsTab.name, initialChildren: children);

  static const String name = 'BaseFriendsTab';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BaseFriendsPage();
    },
  );
}

/// generated route for
/// [BaseProfilePage]
class BaseProfileTab extends PageRouteInfo<void> {
  const BaseProfileTab({List<PageRouteInfo>? children})
    : super(BaseProfileTab.name, initialChildren: children);

  static const String name = 'BaseProfileTab';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BaseProfilePage();
    },
  );
}

/// generated route for
/// [ChatPage]
class ChatRoute extends PageRouteInfo<ChatRouteArgs> {
  ChatRoute({Key? key, required ChatDTO chat, List<PageRouteInfo>? children})
    : super(
        ChatRoute.name,
        args: ChatRouteArgs(key: key, chat: chat),
        initialChildren: children,
      );

  static const String name = 'ChatRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ChatRouteArgs>();
      return WrappedRoute(
        child: ChatPage(key: args.key, chat: args.chat),
      );
    },
  );
}

class ChatRouteArgs {
  const ChatRouteArgs({this.key, required this.chat});

  final Key? key;

  final ChatDTO chat;

  @override
  String toString() {
    return 'ChatRouteArgs{key: $key, chat: $chat}';
  }
}

/// generated route for
/// [ChatsPage]
class ChatsRoute extends PageRouteInfo<void> {
  const ChatsRoute({List<PageRouteInfo>? children})
    : super(ChatsRoute.name, initialChildren: children);

  static const String name = 'ChatsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return WrappedRoute(child: const ChatsPage());
    },
  );
}

/// generated route for
/// [FriendsPage]
class FriendsRoute extends PageRouteInfo<void> {
  const FriendsRoute({List<PageRouteInfo>? children})
    : super(FriendsRoute.name, initialChildren: children);

  static const String name = 'FriendsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FriendsPage();
    },
  );
}

/// generated route for
/// [Launcher]
class LauncherRoute extends PageRouteInfo<LauncherRouteArgs> {
  LauncherRoute({Key? key, int? initialTabIndex, List<PageRouteInfo>? children})
    : super(
        LauncherRoute.name,
        args: LauncherRouteArgs(key: key, initialTabIndex: initialTabIndex),
        initialChildren: children,
      );

  static const String name = 'LauncherRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LauncherRouteArgs>(
        orElse: () => const LauncherRouteArgs(),
      );
      return Launcher(key: args.key, initialTabIndex: args.initialTabIndex);
    },
  );
}

class LauncherRouteArgs {
  const LauncherRouteArgs({this.key, this.initialTabIndex});

  final Key? key;

  final int? initialTabIndex;

  @override
  String toString() {
    return 'LauncherRouteArgs{key: $key, initialTabIndex: $initialTabIndex}';
  }
}

/// generated route for
/// [LoginPage]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return WrappedRoute(child: const LoginPage());
    },
  );
}

/// generated route for
/// [ProfilePage]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfilePage();
    },
  );
}

/// generated route for
/// [SearchPage]
class SearchRoute extends PageRouteInfo<void> {
  const SearchRoute({List<PageRouteInfo>? children})
    : super(SearchRoute.name, initialChildren: children);

  static const String name = 'SearchRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return WrappedRoute(child: const SearchPage());
    },
  );
}

/// generated route for
/// [SplashPage]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashPage();
    },
  );
}

/// generated route for
/// [TempPage]
class TempRoute extends PageRouteInfo<TempRouteArgs> {
  TempRoute({required String title, Key? key, List<PageRouteInfo>? children})
    : super(
        TempRoute.name,
        args: TempRouteArgs(title: title, key: key),
        initialChildren: children,
      );

  static const String name = 'TempRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TempRouteArgs>();
      return TempPage(title: args.title, key: args.key);
    },
  );
}

class TempRouteArgs {
  const TempRouteArgs({required this.title, this.key});

  final String title;

  final Key? key;

  @override
  String toString() {
    return 'TempRouteArgs{title: $title, key: $key}';
  }
}
