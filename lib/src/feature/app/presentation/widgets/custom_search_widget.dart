
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:golub/src/core/gen/assets.gen.dart';
// import 'package:golub/src/core/presentation/widgets/textfields/custom_textfield.dart';
// import 'package:golub/src/core/theme/resources.dart';

// class CustomSearchWidget extends StatelessWidget {
//   const CustomSearchWidget({
//     super.key,
//     required this.hintText,
//     this.controller,
//     this.fillColor,
//     this.onChanged,
//     this.enabled,
//     this.autofocus
//   });


//   final String hintText;
//   final TextEditingController? controller;
//   final Color? fillColor;
//   final void Function(String text)? onChanged;
//   final bool? enabled;
//   final bool? autofocus;


//   @override
//   Widget build(BuildContext context) {
//     return CustomTextField(
//       controller: controller,
//       contentPadding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 15
//       ),
//       fillColor: fillColor ?? AppColors.bg,
//       hintText: hintText,
//       hintStyle: AppTextStyles.fs16w400.copyWith(
//         color: AppColors.kSeparator,
//       ),
//       prefixIconWidget: Padding(
//         padding: const EdgeInsets.only(left: 16, right: 8),
//         child: SvgPicture.asset(
//           width: 24,
//           height: 24,
//           Assets.icons.search.path,
//         ),
//       ),
//       textStyle: AppTextStyles.fs16w400,
//       enabled: enabled ?? true,
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(16),
//         borderSide: BorderSide.none
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(16),
//         borderSide: BorderSide.none,
//       ),
//       onChanged: onChanged,
//       autofocus: autofocus ?? false,
//     );
//   }
// }
