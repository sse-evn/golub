// ignore_for_file: deprecated_member_use
import 'package:golub/src/core/theme/resources.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SimpleAlert extends StatefulWidget {
  const SimpleAlert({super.key, required this.title, this.onTap});

  final String? title;
  final void Function()? onTap;

  @override
  State<SimpleAlert> createState() => _SimpleAlertState();

  static Future<bool?> show(BuildContext context, {String? title, void Function()? onTap}) async =>
      showDialog(
        context: context,
        useRootNavigator: false,
        builder: (BuildContext context) => SimpleAlert(
          title: title,
          onTap: onTap,
        ),
      );
}

class _SimpleAlertState extends State<SimpleAlert> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 50),
      alignment: Alignment.center,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: Container(
        // padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Gap(16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.title ?? '',
                style: AppTextStyles.fs17w600.copyWith(height: 1.4),
                textAlign: TextAlign.center,
              ),
            ),
            const Gap(16),
            Divider(
              height: 1,
              color: Colors.black.withOpacity(0.2),
            ),
            const Gap(11),
            InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: widget.onTap ??  () {
                Navigator.pop(context);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Ок',
                    style: AppTextStyles.fs17w600
                        .copyWith(color: const Color(0xFF007AFF)),
                  ),
                ],
              ),
            ),
            const Gap(11)
          ],
        ),
      ),
    );
  }
}
