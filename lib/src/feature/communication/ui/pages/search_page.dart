import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:golub/src/core/constant/constants.dart';
import 'package:golub/src/core/gen/assets.gen.dart';
import 'package:golub/src/core/presentation/widgets/textfields/custom_textfield.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/core/utils/extensions/context_extension.dart';
import 'package:golub/src/feature/app/presentation/widgets/bouncy_button.dart';
import 'package:golub/src/feature/app/presentation/widgets/custom_appbar_widget.dart';
import 'package:golub/src/feature/app/router/app_router.dart';
import 'package:golub/src/feature/communication/cubit/search_users_cubit.dart';

@RoutePage()
class SearchPage extends StatefulWidget implements AutoRouteWrapper {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchUsersCubit(
        repository: context.repository.communicationRepository
      ),
      child: this,
    );
  }
}

class _SearchPageState extends State<SearchPage> {
  Timer? _debounce;
  final TextEditingController _controller = TextEditingController();

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (mounted) {
        context.read<SearchUsersCubit>().searchUsers(query);
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            title: Container(
              height: 44,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF292929),
                borderRadius: BorderRadius.circular(22)
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  SvgPicture.asset(
                    Assets.icons.search.path,
                    colorFilter: const ColorFilter.mode(Colors.white54, BlendMode.srcIn),
                    width: 20,
                    height: 20,
                  ),
                  const Gap(8),
                  Expanded(
                    child: CustomTextField(
                      controller: _controller,
                      onChanged: _onSearchChanged,
                      autofocus: true,
                      hintText: 'Поиск...',
                      hintStyle: const TextStyle(color: Colors.white54, fontSize: 16),
                      textStyle: const TextStyle(color: Colors.white, fontSize: 16),
                      contentPadding: const EdgeInsets.symmetric(vertical: 11),
                      fillColor: Colors.transparent,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      cursorColor: AppColors.primary,                      
                    )
                  ),
                  const Gap(8),
                  BouncyButton(
                    onTap: () => context.router.maybePop(),
                    child: const Icon(Icons.close_rounded, color: Colors.white54, size: 20)
                  )
                ],
              ),
            )
          ),


          Expanded(
            child: BlocBuilder<SearchUsersCubit, SearchUsersState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const Center(
                    child: Text(
                      'Введите имя пользователя для поиска',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                  ),
                  loading: () => const Center(
                    child: CupertinoActivityIndicator(),
                  ),
                  error: (message) => Center(
                    child: Text(message, style: AppTextStyles.fs14w400),
                  ),
                  success: (users) {
                    if (users.isEmpty) {
                      return Center(
                        child: Text('Пользователи не найдены', style: AppTextStyles.fs14w400),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final user = users[index];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: ClipOval(
                            child: CachedNetworkImage(
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              imageUrl: '${Constants.baseUrl}${user.avatarUrl}',
                              progressIndicatorBuilder: (_,__,___) => const CupertinoActivityIndicator(),
                              errorWidget: (_, __, ___) => SvgPicture.asset(Assets.icons.noAvatar.path)
                            ),
                          ),
                          title: Row(
                            children: [
                              Text(user.displayName ?? user.username ?? '', style: AppTextStyles.fs16w500),
                              if (user.isVerified ?? false) ... [
                                const Gap(4),
                                const Icon(Icons.verified, size: 16, color: AppColors.primary)
                              ]
                            ],
                          ),
                          subtitle: Text('@${user.username}', style: AppTextStyles.fs13w400.copyWith(color: AppColors.textGrey)),
                          onTap: () async {
                            if (user.id == null) return;
                            try {
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (_) => const Center(child: CupertinoActivityIndicator()),
                              );
                              
                              final createdChat = await context.repository.communicationRepository.createConversation(partnerId: user.id!);
                              final chat = createdChat.copyWith(
                                partnerUsername: user.username,
                                partnerDisplayName: user.displayName,
                                partnerAvatarUrl: user.avatarUrl,
                                partnerIsVerified: user.isVerified,
                              );
                              
                              if (context.mounted) {
                                Navigator.pop(context); // close loading
                                context.router.replace(ChatRoute(chat: chat));
                              }
                            } catch (e) {
                              if (context.mounted) {
                                Navigator.pop(context); // close loading
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Ошибка при открытии чата: $e')),
                                );
                              }
                            }
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}