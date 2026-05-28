import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:golub/src/core/constant/constants.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/feature/communication/models/message_dto.dart';
import 'package:intl/intl.dart';

import 'package:golub/src/feature/app/presentation/widgets/bouncy_button.dart';

class MessageBubble extends StatelessWidget {
  final MessageDTO message;
  final bool isMe;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    final timeStr = message.timestamp != null 
        ? DateFormat('HH:mm').format(DateTime.fromMillisecondsSinceEpoch(message.timestamp! * 1000))
        : '';

    return BouncyButton(
      onTap: () {}, // Add a simple bounce effect on tap to make it dynamic
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: isMe ? const LinearGradient(
            colors: [Color(0xFF4DA6FF), AppColors.primary], // Beautiful gradient for sender
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ) : null,
          color: isMe ? null : Colors.white, // Clean white for receiver
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: Radius.circular(isMe ? 20 : 6), // Sharper tail
            bottomRight: Radius.circular(isMe ? 6 : 20),
          ),
          boxShadow: [
            BoxShadow(
              color: isMe 
                  ? AppColors.primary.withValues(alpha: 0.25)
                  : Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 4), // Soft, modern elevation
            ),
          ],
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            if (message.imageUrl != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: '${Constants.baseUrl}${message.imageUrl}',
                    placeholder: (context, url) => Container(
                      height: 150,
                      color: isMe ? Colors.white24 : AppColors.lightGrey,
                      child: const Center(child: CupertinoActivityIndicator()),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 150,
                      color: isMe ? Colors.white24 : AppColors.lightGrey,
                      child: const Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  ),
                ),
              ),
            if (message.text != null && message.text!.isNotEmpty)
              Text(
                message.text!,
                style: AppTextStyles.fs16w400h1_6.copyWith(
                  color: isMe ? Colors.white : AppColors.neutralBlack,
                  height: 1.4, // Better line height
                ),
              ),
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  timeStr,
                  style: AppTextStyles.fs11w400.copyWith(
                    color: isMe ? Colors.white.withValues(alpha: 0.8) : AppColors.base700,
                    fontSize: 10, // Slightly smaller for elegance
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    Icons.done_all, // Represents read status
                    size: 14,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
