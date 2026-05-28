// ignore_for_file: deprecated_member_use

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:golub/src/core/gen/assets.gen.dart';
import 'package:golub/src/core/presentation/widgets/other/custom_loading_overlay_widget.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:golub/src/core/utils/extensions/context_extension.dart';
import 'package:golub/src/core/utils/extensions/string_extension.dart';
import 'package:golub/src/feature/app/router/app_router.dart';
import 'package:golub/src/feature/profile/bloc/profile_bloc.dart';
import 'package:golub/src/feature/profile/ui/widgets/change_language_bottom_sheet.dart';
import 'package:loader_overlay/loader_overlay.dart';

@RoutePage()
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {



  String _getLanguage(String lang) {
    switch (lang) {
      case "kk":
        return "Қазақша";
      case "ru":
        return "Русский";
      case "en":
        return "English";
      default:
        return "Русский";
    }
  }


  ///
  /// UI
  ///
  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      overlayColor: AppColors.barrierColor,
      overlayWidgetBuilder: (progress) => const CustomLoadingOverlayWidget(),
      child: Scaffold(

        body: BlocBuilder<ProfileBLoC, ProfileState>(
          builder: (context, state) {
            return state.when(
              loading: () => const Center(
                child: CupertinoActivityIndicator(),
              ), 
              exited:(message) => Text(message), 
              error: (message) => Text(message),
    
              loaded:(user) {
                return Column(
                  children: [
                
                    ///
                    /// Avatar, full name, phone number
                    ///
                    
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20)
                        )
                      ),
                      child: SafeArea(
                        child: Column(
                          children: [
                    
                            // ///
                            // /// Avatar
                            // ///
                            // Container(
                            //   height: 100,
                            //   width: 100,
                            //   decoration: BoxDecoration(
                            //     color: AppColors.base300,
                            //     borderRadius: BorderRadius.circular(100),
                            //   ),
                            //   clipBehavior: Clip.hardEdge,
                            //   child: user.photoUrl == null 
                            //     ? Padding(
                            //       padding: const EdgeInsets.all(12.0),
                            //       child: SvgPicture.asset(
                            //         Assets.icons.user.path,
                            //       ),
                            //     )
                            //     : CachedNetworkImage(
                            //       imageUrl: user.photoUrl ?? '',
                            //       fit: BoxFit.cover,
                            //       progressIndicatorBuilder: (context, url, progress) => const Center(child: CupertinoActivityIndicator()),
                            //       errorWidget: (context, url, error) => const Center(child: Icon(Icons.image_not_supported_rounded)),
                            //     ) 
                            // ),
                    
                            const Gap(16),
                    
                    
                            ///
                      
                          ],
                        ),
                      ),
                    ),
                
                    const Gap(12),
                
                  
                ]);
              }, 
            );
          }
        ),
      ),
    );
  }

  GestureDetector _builderSettingsCard(
    {
      required String icon,
      required String title,
      required Widget trailing,
      required Function() onTap,
    }
  ) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 48,
        child: Row(
          children: [
            SvgPicture.asset(
              width: 24,
              height: 24,
              icon,
            ),
            const Gap(12),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.fs16w500,
              ),
            ),
            trailing
          ],
        ),
      ),
    );
  }
}

