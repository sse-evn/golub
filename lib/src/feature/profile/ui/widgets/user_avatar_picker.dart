// import 'dart:io';

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:golub/src/core/gen/assets.gen.dart';
// import 'package:golub/src/core/theme/resources.dart';

// class UserAvatarPicker extends StatelessWidget {
//   final String? avatarPath;
//   final String? avatarUrl;
//   final VoidCallback onTap;
//   final double size;

//   const UserAvatarPicker({
//     super.key,
//     this.avatarPath,
//     this.avatarUrl,
//     required this.onTap,
//     this.size = 100,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           Container(
//             width: size,
//             height: size,
//             decoration: const BoxDecoration(
//               color: AppColors.base300,
//               shape: BoxShape.circle,
//             ),
//             child: ClipOval(
//               child: _buildAvatarImage(),
//             ),
//           ),
//           // Positioned(
//           //   bottom: size * 0.05,
//           //   right: size * 0.08,
//           //   child: SvgPicture.asset(
//           //     Assets.icons.camera.path,
//           //     width: size * 0.25,
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }

//   Widget _buildAvatarImage() {
//     if (avatarPath != null) {
//       return Image.file(
//         File(avatarPath!),
//         fit: BoxFit.cover,
//       );
//     }

//     if (avatarUrl != null) {
//       return CachedNetworkImage(
//         imageUrl: avatarUrl!,
//         fit: BoxFit.cover,
//         progressIndicatorBuilder: (context, url, progress) => const Center(child: CupertinoActivityIndicator()),
//         errorWidget: (context, url, error) => const Center(child: Icon(Icons.image_not_supported_rounded)),
//       );
//     }

//     return Padding(
//       padding: EdgeInsets.all(size * 0.12),
//       child: SvgPicture.asset(Assets.icons.user.path),
//     );
//   }
// }