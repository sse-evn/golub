import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/svg.dart';
import 'package:golub/src/core/gen/assets.gen.dart';
import 'package:golub/src/feature/app/presentation/widgets/bouncy_button.dart';

class ZoomDismissImageViewer extends StatefulWidget {
  final String imageUrl;
  final String heroTag;

  const ZoomDismissImageViewer({
    super.key,
    required this.imageUrl,
    required this.heroTag,
  });

  static Future<void> open(
    BuildContext context, {
    required String imageUrl,
    String? heroTag,
  }) {
    final tag = heroTag ?? imageUrl;

    return Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        barrierColor: Colors.transparent,
        pageBuilder: (_, __, ___) {
          return ZoomDismissImageViewer(
            imageUrl: imageUrl,
            heroTag: tag,
          );
        },
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  State<ZoomDismissImageViewer> createState() => _ZoomDismissImageViewerState();
}

class _ZoomDismissImageViewerState extends State<ZoomDismissImageViewer> {
  final TransformationController _transformationController = TransformationController();
  double _bgOpacity = 1.0;
  double _offsetY = 0.0;
  bool _canDismiss = true;

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    final scale = _transformationController.value.storage[0];
    
    if (scale > 1.05) {
      _canDismiss = false;
      return;
    }

    if (!_canDismiss) return;

    setState(() {
      _offsetY += details.delta.dy;
      final distance = _offsetY.abs();
      _bgOpacity = (1.0 - (distance / 300.0)).clamp(0.0, 1.0);
    });
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (!_canDismiss) {
      _canDismiss = true;
      return;
    }

    final distance = _offsetY.abs();
    final velocity = details.velocity.pixelsPerSecond.dy.abs();

    if (distance > 100 || velocity > 800) {
      Navigator.of(context).pop();
    } else {
      setState(() {
        _offsetY = 0.0;
        _bgOpacity = 1.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(_bgOpacity),
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onVerticalDragUpdate: _onVerticalDragUpdate,
              onVerticalDragEnd: _onVerticalDragEnd,
              child: Transform.translate(
                offset: Offset(0, _offsetY),
                child: Hero(
                  tag: widget.heroTag,
                  child: InteractiveViewer(
                    transformationController: _transformationController,
                    minScale: 1.0,
                    maxScale: 4.0,
                    child: CachedNetworkImage(
                      imageUrl: widget.imageUrl,
                      fit: BoxFit.contain,
                      placeholder: (_, __) => const Center(
                        child: CupertinoActivityIndicator(color: Colors.white),
                      ),
                      errorWidget: (_, __, ___) => const Center(
                        child: Icon(
                          Icons.broken_image,
                          color: Colors.white70,
                          size: 64,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Close button
          Positioned(
            top: 16 + MediaQuery.of(context).padding.top,
            left: 16,
            right: 16,
            child: Row(
              children: [
                // BouncyButton(
                //   onTap: () {
                //     context.maybePop();
                //   },
                //   child: SvgPicture.asset(
                //     color: Colors.white,
                //     Assets.icons.backButton.path
                //   ),
                // ),
                // const Spacer(),
                // BouncyButton(
                //   child:  SvgPicture.asset(
                //     Assets.icons.downloadGreen.path,
                //     color: Colors.white,
                //     width: 40,
                //     height: 40,
                //   ),
                //   onTap: () async {
                    
                //   },
                // ),
              ],
            ),
          ),
          // Download button
          
        ],
      ),
    );
  }
}
