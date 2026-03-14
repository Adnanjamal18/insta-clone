import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:instaclone/models/post.dart';
import 'package:instaclone/utils/responsive_helper.dart';

class PostMedia extends StatefulWidget {
  final Post post;

  const PostMedia({super.key, required this.post});

  @override
  State<PostMedia> createState() => _PostMediaState();
}

class _PostMediaState extends State<PostMedia> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  // InteractiveViewer setup for pinch-to-zoom
  final TransformationController _transformationController =
      TransformationController();
  TapDownDetails? _doubleTapDetails;

  @override
  void dispose() {
    _pageController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  void _handleDoubleTapDown(TapDownDetails details) {
    _doubleTapDetails = details;
  }

  void _handleDoubleTap() {
    if (_transformationController.value != Matrix4.identity()) {
      _transformationController.value = Matrix4.identity();
    } else {
      final position = _doubleTapDetails!.localPosition;
      // For a 3x zoom
      _transformationController.value =
          Matrix4.identity()
            ..translate(-position.dx * 2, -position.dy * 2)
            ..scale(3.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isCarousel = widget.post.imageUrls.length > 1;

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            AspectRatio(
              aspectRatio: 1.0, // Instagram standard square
              child:
                  isCarousel
                      ? PageView.builder(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                        itemCount: widget.post.imageUrls.length,
                        itemBuilder: (context, index) {
                          return _buildZoomableImage(
                            widget.post.imageUrls[index],
                          );
                        },
                      )
                      : _buildZoomableImage(widget.post.imageUrls.first),
            ),

            // Carousel Indicator overlay (top right)
            if (isCarousel)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: ResponsiveHelper.symetric(context, h: 10, v: 5),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(
                      ResponsiveHelper.scaleV(context, 15),
                    ),
                  ),
                  child: Text(
                    '${_currentIndex + 1}/${widget.post.imageUrls.length}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: ResponsiveHelper.scaleV(context, 12),
                    ),
                  ),
                ),
              ),
          ],
        ),

        // Carousel Dots (below image)
        if (isCarousel)
          Padding(
            padding: EdgeInsets.only(
              top: ResponsiveHelper.scaleV(context, 8.0),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.post.imageUrls.length,
                (index) => Container(
                  margin: ResponsiveHelper.symetric(context, h: 2.5),
                  width: ResponsiveHelper.scaleV(context, 6),
                  height: ResponsiveHelper.scaleV(context, 6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        _currentIndex == index
                            ? const Color(0xFF3897F0) // Instagram Blue
                            : Colors.grey.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildZoomableImage(String imageUrl) {
    return GestureDetector(
      onDoubleTapDown: _handleDoubleTapDown,
      onDoubleTap: _handleDoubleTap,
      child: InteractiveViewer(
        transformationController: _transformationController,
        panEnabled:
            false, // Set it to false to prevent panning while not zoomed
        boundaryMargin: const EdgeInsets.all(double.infinity),
        minScale: 1.0,
        maxScale: 4.0,
        onInteractionEnd: (details) {
          // Snap back to original scale on release
          _transformationController.value = Matrix4.identity();
        },
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          placeholder:
              (context, url) => Container(
                color: Colors.grey[200],
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
          errorWidget:
              (context, url, error) => Container(
                color: Colors.grey[200],
                child: const Icon(Icons.error, color: Colors.grey),
              ),
        ),
      ),
    );
  }
}
