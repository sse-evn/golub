import 'package:flutter/material.dart';
import 'package:golub/src/core/theme/resources.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.onPressed,
    required this.style,
    required this.child,
    super.key,
    this.width,
    this.height,
    this.text = '',
    this.isExpanded = true,
    this.onLongPress,
    this.allowTapButton,
    this.allowStyle,
  });
  final Widget? child;
  final VoidCallback? onPressed;
  final ButtonStyle? style;
  final ButtonStyle? allowStyle;
  final double? width;
  final double? height;
  final String text;
  final bool isExpanded;
  final VoidCallback? onLongPress;
  final ValueNotifier<bool>? allowTapButton;

  @override
  Widget build(BuildContext context) {
    Widget getWidget(bool allowTap) => SizedBox(
          width: width ?? (isExpanded ? double.infinity : null),
          height: height,
          child: ElevatedButton(
            onPressed: allowTap ? onPressed : null,
            onLongPress: onLongPress,
            style: style,
            child: child ??
              Text(
                text,
                style: AppTextStyles.fs16w600.copyWith(color: Colors.white),
                textAlign: TextAlign.center,
              ),
          ),
        );

    if (allowTapButton != null) {
      return ValueListenableBuilder(
        valueListenable: allowTapButton!,
        builder: (context, v, c) => getWidget(v),
      );
    }

    return getWidget(true);
  }
}

class CustomButtonStyles {
  const CustomButtonStyles._();

  static ButtonStyle mainButtonStyle(
    BuildContext context, {
    double elevation = 0,
    double radius = 16,
    double height = 52,
    Color? backgroundColor = AppColors.primary,
    Color? foregroundColor = Colors.white,
    Color? disabledForegroundColor = Colors.white,
    Color? disabledBackgroundColor = AppColors.lightGrey,
    Color? shadowColor,
    EdgeInsetsGeometry padding = EdgeInsets.zero,
    BorderSide side = BorderSide.none,
  }) =>
      ElevatedButton.styleFrom(
        fixedSize: Size.fromHeight(height),
        foregroundColor: foregroundColor,
        backgroundColor: backgroundColor,
        disabledForegroundColor: disabledForegroundColor,
        disabledBackgroundColor: disabledBackgroundColor,
        elevation: elevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(radius)),
          side: side,
        ),
        padding: padding,
      );

  static ButtonStyle greyButtonStyle(
    BuildContext context, {
    double elevation = 0,
    double radius = 16,
    double height = 52,
    Color? backgroundColor = const Color(0xFFD9D9D9),
    Color? foregroundColor = Colors.black,
    Color? disabledForegroundColor = Colors.white,
    Color? disabledBackgroundColor,
    Color? shadowColor,
    EdgeInsetsGeometry? padding = EdgeInsets.zero,
    BorderSide side = BorderSide.none,
  }) =>
      ElevatedButton.styleFrom(
        fixedSize: Size.fromHeight(height),
        foregroundColor: foregroundColor,
        backgroundColor: backgroundColor,
        // backgroundColor ?? AppColors.mainColor,
        disabledForegroundColor: disabledForegroundColor,
        // disabledBackgroundColor: disabledBackgroundColor ?? context.theme.mainColor.withOpacity(0.4),
        // elevation: elevation,
        shadowColor: Colors.transparent,
        // shadowColor: shadowColor ?? context.theme.background50,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(radius)),
          side: side,
        ),
        padding: padding,
      );

  static ButtonStyle mainMuteButtonStyle(
    BuildContext context, {
    double elevation = 0,
    double radius = 16,
    double height = 52,
    Color? backgroundColor = AppColors.mainColor,
    Color? foregroundColor = Colors.white,
    Color? disabledForegroundColor = Colors.white,
    Color? disabledBackgroundColor,
    Color? shadowColor,
    EdgeInsetsGeometry? padding,
    BorderSide side = BorderSide.none,
  }) =>
      ElevatedButton.styleFrom(
        fixedSize: Size.fromHeight(height),
        foregroundColor: foregroundColor,
        backgroundColor: backgroundColor,
        disabledForegroundColor: disabledForegroundColor,
        // disabledBackgroundColor: disabledBackgroundColor ?? context.theme.mainColor.withOpacity(0.4),
        elevation: elevation,
        // shadowColor: shadowColor ?? context.theme.background50,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(radius)),
          side: side,
        ),
        padding: padding,
      );

  static ButtonStyle borderButtonStyle(
    BuildContext context, {
    double elevation = 0,
    double radius = 16,
    double height = 52,
    Color? backgroundColor = Colors.white,
    Color? foregroundColor = AppColors.primary,
    Color? disabledForegroundColor = Colors.white,
    Color? disabledBackgroundColor,
    Color? shadowColor,
    EdgeInsetsGeometry? padding,
    BorderSide side = BorderSide.none,
  }) =>
      ElevatedButton.styleFrom(
        fixedSize: Size.fromHeight(height),
        foregroundColor: foregroundColor,
        backgroundColor: backgroundColor,
        disabledForegroundColor: disabledForegroundColor,
        // disabledBackgroundColor: disabledBackgroundColor ?? context.theme.mainColor.withOpacity(0.4),
        elevation: elevation,
        // shadowColor: shadowColor ?? context.theme.background50,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(radius)),
          side: const BorderSide(color: AppColors.mainColor, width: 1),
        ),
        padding: padding,
      );
}
