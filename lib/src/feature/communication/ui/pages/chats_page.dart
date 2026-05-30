import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:golub/src/core/gen/assets.gen.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/feature/app/presentation/widgets/bouncy_button.dart';
import 'package:golub/src/feature/app/router/app_router.dart';
import 'package:golub/src/feature/communication/cubit/chats_cubit.dart';
import 'package:golub/src/feature/communication/ui/pages/search_page.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:golub/src/core/utils/extensions/context_extension.dart';

import 'package:golub/src/feature/app/presentation/widgets/custom_appbar_widget.dart';

import '../widgets/chat_card.dart';

@RoutePage()
class ChatsPage extends StatefulWidget implements AutoRouteWrapper {
  const ChatsPage({super.key});

  @override
  State<ChatsPage> createState() => _ChatsPageState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:(context) => ChatsCubit(
            repository: context.repository.communicationRepository
          ),
        )
      ], 
      child: this
    );
  }
}

class _ChatsPageState extends State<ChatsPage> {
  final RefreshController _refreshController = RefreshController();

  @override
  void initState() {
    _load();
    super.initState();
  }


  void _load() {
    context.read<ChatsCubit>().getConversations();
  }

  void _onRefresh() async {
    await Future<void>.delayed(const Duration(seconds: 1));

    // Cubit
    if (!mounted) return;
    _load();

    if (mounted) {
      _refreshController.refreshCompleted();
    }
  }



  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: const Text(
              'Golub',
              style: AppTextStyles.fs22w600,
            ),
            actions: [
              BouncyButton(
                onTap: () {
                  context.router.push(const SearchRoute()).whenComplete(() {
                    context.read<ChatsCubit>().getConversations();
                  });
                },
                child: SvgPicture.asset(
                  Assets.icons.search.path,
                  color: Colors.white,
                  width: 24,
                  height: 24,
                ), 
              )
            ],
          ),

          Expanded(
            child: SmartRefresher(
              controller: _refreshController,
              onRefresh: _onRefresh,
              child: SingleChildScrollView(
                // padding: const EdgeInsets.only(top: 10, bottom: 10),
                child: BlocBuilder<ChatsCubit, ChatsState>(
                  builder:(context, state) {
                    return state.when(
                      initial: () => const SizedBox.shrink(), 
                      loading:() => const Center(child: CupertinoActivityIndicator()), 
                      error: (message) => Text(message),
                      success:(chats) {
                        return Column(
                          children: List.generate(chats.length, (index){
                            return ChatCard(chat: chats[index]);
                          }),
                        );
                      }, 
                    );
                  },
                ),
              ),
            ) 
          ),
          
        ],
      ),
    );
  }
}