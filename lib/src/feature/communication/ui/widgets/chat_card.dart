import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:golub/src/core/constant/constants.dart';
import 'package:golub/src/core/gen/assets.gen.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/feature/app/presentation/widgets/bouncy_button.dart';
import 'package:golub/src/feature/app/router/app_router.dart';
import 'package:golub/src/feature/communication/models/chat_dto.dart';

class ChatCard extends StatelessWidget {
  final ChatDTO chat;
  const ChatCard({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        context.router.push(ChatRoute(chat: chat));
      },
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            children: [
          
              BouncyButton(
                onTap: () {},
                child: ClipOval(
                  child: CachedNetworkImage(
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    imageUrl: '${Constants.baseUrl}${chat.partnerAvatarUrl}',
                    progressIndicatorBuilder: (_,__,___) => const CupertinoActivityIndicator(),
                    errorWidget: (_, __, ___) => SvgPicture.asset(Assets.icons.noAvatar.path)
                  ),
                ), 
              ),
          
              const Gap(8),
              
              Column(
                children: [
                  Row(
                    children: [
                      Text(
                        chat.partnerUsername ?? '',
                        style: AppTextStyles.fs16w500,
                      ),
                      if (chat.partnerIsVerified ?? false) ... [
                        const Gap(4),
                        const Icon(Icons.verified, size: 16, color: AppColors.primary)
                      ]
                    ],
                  ),
      
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}