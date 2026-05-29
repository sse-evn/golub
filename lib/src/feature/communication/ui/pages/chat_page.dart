import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:flutter/services.dart';import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:golub/src/core/constant/constants.dart';
import 'package:golub/src/core/gen/assets.gen.dart';
import 'package:golub/src/core/presentation/widgets/dialog/toaster.dart';
import 'package:golub/src/core/presentation/widgets/textfields/custom_textfield.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/core/utils/extensions/context_extension.dart';
import 'package:golub/src/core/utils/extensions/datetime_extension.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:golub/src/feature/app/presentation/widgets/bouncy_button.dart';
import 'package:golub/src/feature/app/presentation/widgets/custom_appbar_widget.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';
import 'package:golub/src/feature/communication/cubit/messages_cubit.dart';
import 'package:golub/src/feature/communication/models/chat_dto.dart';
import 'package:golub/src/feature/communication/models/message_dto.dart';
import 'package:golub/src/feature/communication/ui/widgets/message_bubble.dart';

@RoutePage()
class ChatPage extends StatefulWidget implements AutoRouteWrapper {
  final ChatDTO chat;

  const ChatPage({super.key, required this.chat});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => MessagesCubit(
        repository: context.repository.communicationRepository,
      ),
      child: this,
    );
  }

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> with WidgetsBindingObserver, TickerProviderStateMixin {
  // Overlay
  OverlayEntry? _overlayEntry;
  RenderBox? _activeRenderBox;
  final ValueNotifier<({Offset offset, Size size})> _positionNotifier =
      ValueNotifier((offset: Offset.zero, size: Size.zero));
  final ValueNotifier<bool> _isOverlayVisible = ValueNotifier(false);

  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final MessagesCubit _cubit;
  Set<int>? _initialMessageIds;

  final _record = AudioRecorder();
  bool _isRecording = false;
  String? _recordingPath;
  bool _hasText = false;

  late final AnimationController _swipeController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _cubit = context.read<MessagesCubit>();
    _initChat();
    _textController.addListener(_onTextChanged);
    _swipeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
  }

  void _onTextChanged() {
    final hasText = _textController.text.trim().isNotEmpty;
    if (hasText != _hasText) {
      setState(() {
        _hasText = hasText;
      });
    }
  }

  @override
  void didChangeMetrics() {
    _refreshPosition();
    _scrollToBottom();
  }

  void _refreshPosition() {
    if (_activeRenderBox == null || !_activeRenderBox!.attached) return;
    final offset = _activeRenderBox!.localToGlobal(Offset.zero);
    final size = _activeRenderBox!.size;
    _positionNotifier.value = (offset: offset, size: size);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _activeRenderBox = null;
    _isOverlayVisible.value = false;
  }

  void _showOverlayMenu({
    required BuildContext context,
    required MessageDTO message,
    required RenderBox renderBox,
    required bool isMe,
  }) {
    _removeOverlay();

    _activeRenderBox = renderBox;
    _isOverlayVisible.value = true;

    _positionNotifier.value = (
      offset: renderBox.localToGlobal(Offset.zero),
      size: renderBox.size,
    );

    _overlayEntry = OverlayEntry(
      builder: (overlayContext) {
        return TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          tween: Tween(begin: 0.0, end: 1.0),
          builder: (_, value, __) {
            return ValueListenableBuilder(
              valueListenable: _positionNotifier,
              builder: (_, position, __) {
                final offset = position.offset;
                final size = position.size;
                final screenHeight = MediaQuery.of(context).size.height;
                final screenWidth = MediaQuery.of(context).size.width;
                final showMenuBelow = offset.dy < screenHeight / 2;

                return Material(
                  color: Colors.transparent,
                  child: Stack(
                    children: [
                      GestureDetector(
                        onTap: _removeOverlay,
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 200),
                          opacity: value.clamp(0.0, 1.0),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(
                              sigmaX: 10 * value,
                              sigmaY: 10 * value,
                            ),
                            child: Container(
                              color: Colors.black.withOpacity(0.1 * value),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: offset.dy,
                        left: !isMe ? offset.dx : null,
                        right: isMe
                            ? (screenWidth - (offset.dx + size.width))
                            : null,
                        child: Opacity(
                          opacity: value.clamp(0.0, 1.0),
                          child: Transform.scale(
                            scale: 0.9 + (0.1 * value),
                            child: MessageBubble(
                              message: message,
                              isMe: isMe,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: showMenuBelow
                            ? (offset.dy + size.height + 8)
                            : null,
                        bottom: !showMenuBelow
                            ? (screenHeight - offset.dy + 8)
                            : null,
                        left: !isMe ? offset.dx : null,
                        right: isMe
                            ? (screenWidth - (offset.dx + size.width))
                            : null,
                        child: Opacity(
                          opacity: value.clamp(0.0, 1.0),
                          child: Transform.scale(
                            scale: 0.8 + (0.2 * value),
                            alignment:
                                !isMe ? Alignment.topLeft : Alignment.topRight,
                            child: Container(
                              width: 180,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.95),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  )
                                ],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildMenuItem(
                                    icon: Icons.copy_rounded,
                                    text: 'Копировать',
                                    onTap: () {
                                      Clipboard.setData(
                                        ClipboardData(
                                          text: message.text ?? '',
                                        ),
                                      );
                                      
                                      Toaster.success(context, message: 'Текст скопирован');
                                      _removeOverlay();
                                    },
                                  ),
                                  if (isMe) ...[
                                    const Divider(height: 1),
                                    _buildMenuItem(
                                      icon: Icons.delete_rounded,
                                      text: 'Удалить',
                                      isDanger: true,
                                      onTap: () {
                                        _removeOverlay();
                                        if (message.id != null) {
                                          context
                                              .read<MessagesCubit>()
                                              .deleteMessage(message.id!);
                                        }
                                      },
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    bool isDanger = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: isDanger ? Colors.red : Colors.black87,
            ),
            const SizedBox(width: 12),
            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: isDanger ? Colors.red : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _initChat() {
    final userStr = context.repository.authDao.user.value;
    if (userStr != null && widget.chat.conversationId != null) {
      final auth = AuthDTO.fromJson(jsonDecode(userStr) as Map<String, dynamic>);
      if (auth.token != null && auth.user?.id != null) {
        _cubit.init(
          conversationId: widget.chat.conversationId!,
          token: auth.token!,
          currentUserId: auth.user!.id!,
        );
      }
    }
  }

  void _sendMessage() {
    final text = _textController.text;
    if (text.trim().isNotEmpty && widget.chat.conversationId != null) {
      _cubit.sendMessage(text, widget.chat.conversationId!);
      _textController.clear();
      _scrollToBottom();
    }
  }

  Future<void> _startRecording() async {
    try {
      if (await _record.hasPermission()) {
        final tempDir = await getTemporaryDirectory();
        _recordingPath = '${tempDir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
        await _record.start(const RecordConfig(), path: _recordingPath!);
        setState(() {
          _isRecording = true;
        });
      }
    } catch (e) {
      debugPrint('Error starting record: $e');
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _record.stop();
      setState(() {
        _isRecording = false;
      });
      
      if (path != null && widget.chat.conversationId != null) {
        _cubit.sendVoiceMessage(path, widget.chat.conversationId!);
      }
    } catch (e) {
      debugPrint('Error stopping record: $e');
    }
  }
  
  Future<void> _cancelRecording() async {
    try {
      await _record.stop();
      setState(() {
        _isRecording = false;
      });
      if (_recordingPath != null) {
        final file = File(_recordingPath!);
        if (file.existsSync()) file.deleteSync();
      }
    } catch (e) {
      debugPrint('Error cancelling record: $e');
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget _buildDateSeparator(DateTime? dateTime) {
    if (dateTime == null) return const SizedBox.shrink();
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Text(
          dateTime.chatDetailTimeHeader(context),
          style: AppTextStyles.fs13w400.copyWith(
            color: AppColors.textGrey,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _record.dispose();
    _positionNotifier.dispose();
    _isOverlayVisible.dispose();
    _textController.dispose();
    _scrollController.dispose();
    _swipeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _overlayEntry == null,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _overlayEntry != null) {
          _removeOverlay();
        }
      },
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
          _removeOverlay();
        },
        child: Scaffold(
        body: Column(
          children: [
            ///
            /// AppBar
            /// 
            CustomAppBar(
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  BouncyButton(
                    onTap: () => context.maybePop(),
                    child: const Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  const Gap(24),
                ],
              ),
              title: Row(
                children: [
                  ClipOval(
                    child: CachedNetworkImage(
                      width: 40,
                      height: 40,
                      imageUrl: '${Constants.baseUrl}${widget.chat.partnerAvatarUrl}',
                      fit: BoxFit.cover,
                      progressIndicatorBuilder: (_, __, ___) => const CupertinoActivityIndicator(),
                      errorWidget: (_, __, ___) => SvgPicture.asset(Assets.icons.noAvatar.path),
                    ),
                  ),
                  const Gap(8),
                  Text(
                    widget.chat.partnerUsername ?? '',
                    style: AppTextStyles.fs16w500,
                  ),
                  if (widget.chat.partnerIsVerified ?? false) ...[
                    const Gap(4),
                    const Icon(Icons.verified, size: 16, color: AppColors.primary),
                  ],
                ],
              ),
              actions: [
                const Gap(16),
                BouncyButton(
                  onTap: () {},
                  child: const Icon(Icons.more_vert_rounded),
                ),
              ],
            ),

            ///
            /// Body
            ///
            Expanded(
              child: BlocConsumer<MessagesCubit, MessagesState>(
                listener: (context, state) {
                  state.maybeWhen(
                    success: (_, __) => _scrollToBottom(),
                    orElse: () {},
                  );
                },
                builder: (context, state) {
                  return state.when(
                    initial: () => const SizedBox(),
                    loading: () => const Center(child: CupertinoActivityIndicator()),
                    error: (msg) => Center(child: Text('Ошибка: $msg')),
                    success: (messages, currentUserId) {
                      if (messages.isEmpty) {
                        return const Center(child: Text('Нет сообщений'));
                      }
                      
                      // Cache initial message IDs so they don't animate when first loaded
                      _initialMessageIds ??= messages.map((m) => m.id).whereType<int>().toSet();
                      
                      final reversedMessages = messages.reversed.toList();
                      
                      return GestureDetector(
                        onHorizontalDragUpdate: (details) {
                          if (details.delta.dx < 0 || _swipeController.value > 0) {
                            double newValue = _swipeController.value - (details.delta.dx / 60);
                            _swipeController.value = newValue.clamp(0.0, 1.0);
                          }
                        },
                        onHorizontalDragEnd: (details) {
                          _swipeController.reverse();
                        },
                        onHorizontalDragCancel: () {
                          _swipeController.reverse();
                        },
                        child: ListView.builder(
                          controller: _scrollController,
                          reverse: true,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          itemCount: reversedMessages.length,
                          itemBuilder: (context, index) {
                            final msg = reversedMessages[index];
                            final isMe = msg.senderId == currentUserId;

                            final nextOlderMsg = index < reversedMessages.length - 1
                                    ? reversedMessages[index + 1]
                                    : null;

                            final msgDate = msg.timestamp != null 
                                ? DateTime.fromMillisecondsSinceEpoch(msg.timestamp! * 1000) 
                                : null;
                                
                            final nextOlderMsgDate = nextOlderMsg?.timestamp != null
                                ? DateTime.fromMillisecondsSinceEpoch(nextOlderMsg!.timestamp! * 1000)
                                : null;

                            final showSeparator = nextOlderMsg == null ||
                                (msgDate != null && nextOlderMsgDate != null && !msgDate.isSameDay(nextOlderMsgDate));

                            return Column(
                              children: [
                                if (showSeparator)
                                  _buildDateSeparator(msgDate),
                                AnimatedBuilder(
                                  animation: _swipeController,
                                  builder: (context, child) {
                                    final offset = _swipeController.value * -60.0;
                                    return Stack(
                                      alignment: Alignment.centerRight,
                                      clipBehavior: Clip.none,
                                      children: [
                                        Transform.translate(
                                          offset: Offset(offset, 0),
                                          child: child,
                                        ),
                                        Positioned(
                                          right: -40 + (40 * _swipeController.value), // slide from right edge
                                          child: Opacity(
                                            opacity: _swipeController.value,
                                            child: Text(
                                              msgDate?.hoursAndMinutes(context) ?? '',
                                              style: AppTextStyles.fs11w400.copyWith(
                                                color: AppColors.base700,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                  child: Builder(
                                    builder: (msgCtx) {
                                      return Align(
                                        alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                                        child: GestureDetector(
                                          onLongPress: () {
                                            final renderBox = msgCtx.findRenderObject() as RenderBox;
                                            _showOverlayMenu(
                                              context: context,
                                              message: msg,
                                              renderBox: renderBox,
                                              isMe: isMe,
                                            );
                                          },
                                          child: MessageBubble(
                                            message: msg, 
                                            isMe: isMe,
                                            animate: msg.id == null || !_initialMessageIds!.contains(msg.id),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            ///
            /// Input
            ///
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
              
                    // BouncyButton(
                    //   onTap: () {},
                    //   child: SvgPicture.asset(
                    //     Assets.icons.paperclip.path,
                    //     color: Colors.white,
                    //     width: 24,
                    //     height: 24,
                    //   ),
                    // ),
      
      
                    Expanded(
                      child: _isRecording
                          ? Container(
                              height: 48,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              decoration: BoxDecoration(
                                color: AppColors.base200,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Row(
                                children: [
                                  const CupertinoActivityIndicator(),
                                  const Gap(12),
                                  const Text('Запись...', style: TextStyle(color: Colors.red)),
                                  const Spacer(),
                                  BouncyButton(
                                    onTap: _cancelRecording,
                                    child: const Icon(Icons.close, color: Colors.grey),
                                  ),
                                ],
                              ),
                            )
                          : CustomTextField(
                              controller: _textController,
                              hintText: 'Сообщение...',
                              onFieldSubmitted: (_) => _sendMessage(),
                            ),
                    ),
                    const Gap(8),
                    _hasText
                        ? BouncyButton(
                            onTap: _sendMessage,
                            child: SvgPicture.asset(Assets.icons.paperPlaneFill.path)
                          )
                        : GestureDetector(
                            onLongPressStart: (_) => _startRecording(),
                            onLongPressEnd: (_) => _stopRecording(),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.mic, color: Colors.white, size: 24),
                            ),
                          ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    ));
  }
}