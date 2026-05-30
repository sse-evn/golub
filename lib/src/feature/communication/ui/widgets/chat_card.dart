import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:golub/src/core/constant/constants.dart';
import 'package:golub/src/core/gen/assets.gen.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/core/utils/extensions/datetime_extension.dart';
import 'package:golub/src/feature/app/presentation/widgets/bouncy_button.dart';
import 'package:golub/src/feature/app/router/app_router.dart';
import 'package:golub/src/feature/communication/cubit/chats_cubit.dart';
import 'package:golub/src/feature/communication/models/chat_dto.dart';

class ChatCard extends StatelessWidget {
  final ChatDTO chat;
  const ChatCard({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        context.router.push(ChatRoute(chat: chat)).whenComplete(() {
          context.read<ChatsCubit>().getConversations();
        });
      },
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            children: [
              BouncyButton(
                onTap: () {
                  // ZoomDismissImageViewer.open(
                  //   context,
                  //   imageUrl: '${Constants.baseUrl}${chat.partnerAvatarUrl}',
                  //   heroTag: '${Constants.baseUrl}${chat.partnerAvatarUrl}',
                  // );
                },
                child: ClipOval(
                  child: CachedNetworkImage(
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      imageUrl: '${Constants.baseUrl}${chat.partnerAvatarUrl}',
                      progressIndicatorBuilder: (_, __, ___) =>
                          const CupertinoActivityIndicator(),
                      errorWidget: (_, __, ___) =>
                          SvgPicture.asset(Assets.icons.noAvatar.path)),
                ),
              ),
              const Gap(8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              chat.partnerUsername ?? '',
                              style: AppTextStyles.fs16w500,
                            ),
                            if (chat.partnerIsVerified ?? false) ...[
                              const Gap(4),
                              const Icon(Icons.verified,
                                  size: 16, color: AppColors.primary)
                            ]
                          ],
                        ),
                        if (chat.lastMessageTimestamp != null)
                          Text(
                            DateTime.fromMillisecondsSinceEpoch(
                                    chat.lastMessageTimestamp! * 1000)
                                .chatItemTime(context),
                            style: AppTextStyles.fs13w400
                                .copyWith(color: AppColors.textGrey),
                          ),
                      ],
                    ),
                    if (chat.lastMessageText != null) ...[
                      const Gap(4),
                      Text(
                        chat.lastMessageText!,
                        style: AppTextStyles.fs14w400
                            .copyWith(color: AppColors.textGrey),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ] else ...[
                      const Gap(4),
                      Text(
                        'No message',
                        style: AppTextStyles.fs14w400
                            .copyWith(color: AppColors.textGrey),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ]
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
