// ignore_for_file: deprecated_member_use

import 'package:animations/animations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:golub/src/core/gen/assets.gen.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:golub/src/core/presentation/widgets/other/custom_loading_overlay_widget.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/feature/app/presentation/widgets/base_tabs.dart';
import 'package:golub/src/feature/app/router/app_router.dart';
import 'dart:async';

class BaseTab extends StatefulWidget {
  const BaseTab({super.key});

  @override
  State<BaseTab> createState() => _BaseTabState();
}

class _BaseTabState extends State<BaseTab> with TickerProviderStateMixin {
  late TabController _tabController;
  StreamSubscription<Map<String, dynamic>>? _notificationSubscription;


  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
    );


    // _notificationSubscription = NotificationService.instance.notificationStream.listen((data) {
    //   if (data['type'] == 'chat_message') {
    //     if (!mounted) return; 
    //     context.read<ChatsCubit>().loadChats();
    //   } else {
    //     if (!mounted) return;
    //     context.read<NotificationCubit>().loadNotifications();
    //   }
    // });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _notificationSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      overlayColor: AppColors.barrierColor,
      overlayWidgetBuilder: (progress) => const CustomLoadingOverlayWidget(),
      child: AutoTabsScaffold(
        routes: const [
          BaseChatsTab(),
          BaseFriendsTab(),
          BaseProfileTab(),
        ],
        transitionBuilder: (context, child, animation) {
          return PageTransitionSwitcher(
            duration: const Duration(seconds: 2),
            reverse: true,
            transitionBuilder: (
              Widget child,
              Animation<double> animation1,
              Animation<double> secondaryAnimation,
            ) {
              return FadeThroughTransition(
                fillColor: Colors.transparent,
                animation: animation,
                secondaryAnimation: secondaryAnimation,
                child: child,
              );
            },
            child: child,
          );
        },
        
        
        bottomNavigationBuilder: (context, tabsRouter) {
          if (_tabController.index != tabsRouter.activeIndex) {
            _tabController.index = tabsRouter.activeIndex;
          }
          return BaseTabBottomNavbar(
            tabController: _tabController,
            tabsRouter: tabsRouter,
          );
        } 
      ),
    );
  }
}

class BaseTabBottomNavbar extends StatefulWidget {
  const BaseTabBottomNavbar({
    super.key,
    required this.tabsRouter,
    required this.tabController,
  });
  final TabsRouter tabsRouter;
  final TabController tabController;

  @override
  State<BaseTabBottomNavbar> createState() => _BaseTabBottomNavbarState();
}

class _BaseTabBottomNavbarState extends State<BaseTabBottomNavbar> {
  int lastTab = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: 2,
        bottom: MediaQuery.viewPaddingOf(context).bottom,
      ),
      // margin: const EdgeInsets.only(left: 16, right: 16),
      decoration: BoxDecoration(
        // borderRadius: const BorderRadius.all(Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 0,
            offset: const Offset(0, 1)
          )
        ],
      ),
      child: TabBar(
        dividerColor: Colors.transparent,
        controller: widget.tabController,
        enableFeedback: false,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        // dividerHeight: 0,
        unselectedLabelStyle: AppTextStyles.fs12w400,
        labelColor: AppColors.mainColor,
        unselectedLabelColor: Colors.white,
        labelStyle: AppTextStyles.fs12w500,
        // indicatorSize: TabBarIndicatorSize.tab,
        indicator: TabDotIndicator(),
        onTap: (value) {
          HapticFeedback.mediumImpact();

          if (widget.tabsRouter.activeIndex == value) {
            widget.tabsRouter.maybePopTop();
            lastTab = value;
          } else {
            widget.tabsRouter.setActiveIndex(value);
            lastTab = value;
          }
        },
        tabs: [
          CustomTabWidget(
            icon: Assets.icons.chats.path,
            activeIcon: Assets.icons.chatsFill.path,
            title: 'Чаты',
            currentIndex: widget.tabController.index,
            tabIndex: 0,
          ),
          CustomTabWidget(
            icon: Assets.icons.users.path,
            activeIcon: Assets.icons.usersFill.path,
            title: 'Друзья',
            currentIndex: widget.tabController.index,
            tabIndex: 1,
          ),
          CustomTabWidget(
            icon: Assets.icons.userCircle.path,
            activeIcon: Assets.icons.userCircleFill.path,
            title: 'Профиль',
            currentIndex: widget.tabController.index,
            tabIndex: 2,
          )
        ],
      ),
    );
  }
}
