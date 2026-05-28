import 'package:golub/src/feature/app/presentation/pages/base_tab.dart';
import 'package:auto_route/auto_route.dart';
import 'package:golub/src/core/utils/extensions/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:golub/src/core/presentation/widgets/other/custom_loading_widget.dart';
import 'package:golub/src/feature/app/bloc/app_bloc.dart';
import 'package:golub/src/feature/app/presentation/pages/force_update_page.dart';
import 'package:golub/src/feature/auth/ui/pages/login_page.dart';
import 'package:golub/src/feature/profile/bloc/profile_bloc.dart';

@RoutePage(name: 'LauncherRoute')
class Launcher extends StatefulWidget {
  const Launcher({super.key, this.initialTabIndex});
  final int? initialTabIndex;

  @override
  State<Launcher> createState() => _LauncherState();
}

class _LauncherState extends State<Launcher> with WidgetsBindingObserver {
  @override
  void initState() {
    FToast().init(context);

    // WidgetsBinding.instance.addPostFrameCallback((time) {
    //   NotificationService().onMessageOpenedApp(context);
    // });

    // NotificationService.instance.getDeviceToken(authDao: context.repository.authDao);

    BlocProvider.of<AppBloc>(context).add(
      AppEvent.checkAuth(
        version: context.dependencies.packageInfo.version,
      ),
    );
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppBloc, AppState>(
      listener: (context, state) {
        state.whenOrNull(
          inApp: () {
            // BlocProvider.of<AppBloc>(context).add(const AppEvent.sendDeviceToken());
            BlocProvider.of<ProfileBLoC>(context).add(const ProfileEvent.getProfile());
            // log('-=-=-=-=-==-=${context.repository.authRepository.user?.language?.id}');

            // if (context.repository.authRepository.user?.language?.id != null &&
            //     context.repository.authRepository.user?.language?.id != 0) {
            //   SettingsScope.of(context).add(
            //     AppSettingsEvent.updateAppSettings(
            //       appSettings: SettingsScope.settingsOf(context).copyWith(
            //         locale: Locale(context.repository.authRepository.user?.language?.id == 2 ? 'kk' : 'ru'),
            //       ),
            //     ),
            //   );
            // }
          },
          notAuthorized: () {
            // SettingsScope.of(context).add(
            //   AppSettingsEvent.updateAppSettings(
            //     appSettings: SettingsScope.settingsOf(context).copyWith(
            //       locale: const Locale('ru'),
            //     ),
            //   ),
            // );
          },
        );
      },
      builder: (context, state) => state.when(
        notAvailableVersion: () => ForceUpdatePage.forceUpdate(
          onTap: () async {},
        ),
        error: (message) => ForceUpdatePage.noAvailable(
          onTap: () async {},
        ),
        inApp: () {
          return const BaseTab();
        },
        notAuthorized: () => const WrappedRoute(child: LoginPage()),

        loading: () => const _Scaffold(
          child: CustomLoadingWidget(),
        ),
      ),
    );
  }
}

class _Scaffold extends StatelessWidget {
  const _Scaffold({
    required this.child,
  });
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(child: child),
      );
}
