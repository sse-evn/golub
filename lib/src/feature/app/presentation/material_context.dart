import 'package:flutter/material.dart';
import 'package:golub/src/core/constant/localization/localization.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/feature/app/presentation/widgets/app_router_builder.dart';
import 'package:golub/src/feature/app/router/app_router.dart';
import 'package:golub/src/feature/communication/ui/widgets/global_call_listener.dart';
import 'package:golub/src/feature/settings/widget/settings_scope.dart';

/// [MaterialContext] is an entry point to the material context.
///
/// This widget sets locales, themes and routing.
class MaterialContext extends StatelessWidget {
  /// {@macro material_context}
  const MaterialContext({super.key});
  // This global key is needed for [MaterialApp]
  // to work properly when Widgets Inspector is enabled.
  // static final _globalKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.settingsOf(context);
    final mediaQueryData = MediaQuery.of(context);
    return AppRouterBuilder(
      createRouter: (context) => AppRouter(),
      builder: (context, informationParser, routerDelegate, router) =>
          MaterialApp.router(
        title: 'Golub',
        onGenerateTitle: (context) => 'Golub',
        routerDelegate: routerDelegate,
        routeInformationParser: informationParser,
        theme: AppTheme.dark,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.dark,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: Localization.localizationDelegates,
        supportedLocales: Localization.supportedLocales,
        locale: settings.locale,
        // builder: (context, child) => MediaQuery.withClampedTextScaling(
        //   maxScaleFactor: 1,
        //   minScaleFactor: 1,
        //   child: LoaderOverlay(child: child!),
        // ),
        builder: (context, child) => GlobalCallListener(
            child: MediaQuery(
          // key: _globalKey,
          data: mediaQueryData.copyWith(
            textScaler: TextScaler.linear(
              mediaQueryData.textScaler
                  .scale(settings.textScale ?? 1)
                  .clamp(0.5, 2),
            ),
          ),
          child: child!,
        )),
      ),
    );
  }
}

