
// lib/widgets/gestures/pinch_zoom_image.dart
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class PinchZoomImage extends StatefulWidget {
  final String imageUrl;
  final Widget child;

  const PinchZoomImage({
    super.key,
    required this.imageUrl,
    required this.child,
  });

  @override
  State<PinchZoomImage> createState() => _PinchZoomImageState();
}

class _PinchZoomImageState extends State<PinchZoomImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isZoomed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  void _onScaleStart(ScaleStartDetails details) {
    _controller.stop();
  }

  void _onScaleUpdate(ScaleUpdateDetails details) {
    if (details.scale > 1.0 && !_isZoomed) {
      setState(() => _isZoomed = true);
    }
  }

  void _onScaleEnd(ScaleEndDetails details) {
    if (_isZoomed) {
      _controller.forward().then((_) {
        setState(() => _isZoomed = false);
        _controller.reset();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onScaleStart: _onScaleStart,
      onScaleUpdate: _onScaleUpdate,
      onScaleEnd: _onScaleEnd,
      child: _isZoomed
          ? FadeTransition(
        opacity: _controller,
        child: Material(
          color: Colors.black,
          child: PhotoViewGallery.builder(
            itemCount: 1,
            builder: (context, index) {
              return PhotoViewGalleryPageOptions(
                imageProvider: NetworkImage(widget.imageUrl),
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 2,
                heroAttributes: PhotoViewHeroAttributes(tag: widget.imageUrl),
              );
            },
            scrollPhysics: const BouncingScrollPhysics(),
            backgroundDecoration: const BoxDecoration(color: Colors.black),
            pageController: PageController(),
            onPageChanged: (index) {},
          ),
        ),
      )
          : widget.child,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}