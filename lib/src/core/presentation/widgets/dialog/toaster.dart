import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:golub/src/core/gen/assets.gen.dart';
import 'package:golub/src/core/theme/resources.dart';


class Toaster {
  static OverlayEntry? _currentEntry;

  // static void showErrorTopShortToast(BuildContext context, String message) {
  //   _showToast(context, message, Assets.icons.redX.path);
  // }

  // static void showTopShortToast(BuildContext context, {required String message}) {
  //   _showToast(context, message, Assets.icons.info.path);
  // }

  // static void success(BuildContext context, {required String message}) {
  //   _showToast(context, message, Assets.icons.checkBox.path);
  // }

  static void success(BuildContext context, {required String message}) {
    _showToast(context, message, Icons.check);
  }

  static void error(BuildContext context, {required String message}) {
    _showToast(context, message, Icons.error);
  }

  static void _showToast(BuildContext context, String message, IconData icon) {
    if (_currentEntry != null && _currentEntry!.mounted) {
      _currentEntry!.remove();
      _currentEntry = null;
    }

    final overlay = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (context) => Align(
        alignment: Alignment.topCenter,
        child: SafeArea(
          child: Material(
            color: Colors.transparent,
            child: _AnimatedToastWidget(
              onDismiss: () {
                if (entry.mounted) {
                  entry.remove();
                  if (_currentEntry == entry) _currentEntry = null;
                }
              },
              child: GestureDetector(
                onTap: () {
                  if (entry.mounted) {
                    entry.remove();
                    if (_currentEntry == entry) _currentEntry = null;
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8
                      )
                    ]
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // SvgPicture.asset(
                      //   iconPath,
                      //   width: 22,
                      //   height: 22,
                      // ),

                      Icon(
                        icon
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          message,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.text,
                            fontSize: 14
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    _currentEntry = entry;
    overlay.insert(entry);

    Future.delayed(const Duration(seconds: 3), () {
      if (entry.mounted) {
        entry.remove();

        if (_currentEntry == entry) {
          _currentEntry = null;
        }
      }
    });
  }
}












class _AnimatedToastWidget extends StatefulWidget {
  final Widget child;
  final VoidCallback onDismiss;

  const _AnimatedToastWidget({
    required this.child,
    required this.onDismiss,
  });

  @override
  State<_AnimatedToastWidget> createState() => _AnimatedToastWidgetState();
}

class _AnimatedToastWidgetState extends State<_AnimatedToastWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.fastOutSlowIn));

    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () => _hide());
  }

  void _hide() async {
    if (mounted) {
      await _controller.reverse();
      widget.onDismiss();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: widget.child,
      ),
    );
  }
}



