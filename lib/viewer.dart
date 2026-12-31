import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'image.dart';
import 'object.dart';

class BookPageViewer extends StatefulWidget {
  const BookPageViewer({
    super.key,
    required this.book,
    required this.pageController,
    required this.onPageChanged,
  });

  final BookInfo book;
  final PageController pageController;
  final ValueChanged<int> onPageChanged;

  @override
  State<BookPageViewer> createState() => _BookPageViewerState();
}

class _BookPageViewerState extends State<BookPageViewer> {
  final Map<int, TransformationController> _transformControllers = <int, TransformationController>{};
  int _currentIndex = 0;

  TransformationController _controllerFor(int pageIndex) {
    return _transformControllers.putIfAbsent(
      pageIndex,
      TransformationController.new,
    );
  }

  @override
  void dispose() {
    for (final TransformationController controller in _transformControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _goToPage(int index) {
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion) {
      widget.pageController.jumpToPage(index);
      return;
    }
    widget.pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool notSinglePageBook = widget.book.pageCount != 1;
    final int bookId = widget.book.id;
    final int pageCount = widget.book.pageCount;

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () {
          if (_currentIndex > 0) {
            _goToPage(_currentIndex - 1);
          }
        },
        const SingleActivator(LogicalKeyboardKey.arrowRight): () {
          if (_currentIndex < pageCount - 1) {
            _goToPage(_currentIndex + 1);
          }
        },
      },
      child: Focus(
        autofocus: true,
        child: Stack(
          children: [
            PageView.builder(
              controller: widget.pageController,
              itemCount: pageCount,
              physics: const ClampingScrollPhysics(),
              onPageChanged: (int index) {
                setState(() => _currentIndex = index);
                widget.onPageChanged(index + 1);
              },
              itemBuilder: (BuildContext context, int index) {
                final String fullPath = 'assets/images/full/$bookId/${index + 1}.png';
                final TransformationController transformCtrl = _controllerFor(index);

                return GestureDetector(
                  onDoubleTapDown: (TapDownDetails details) {
                    if (transformCtrl.value != Matrix4.identity()) {
                      transformCtrl.value = Matrix4.identity();
                    } else {
                      final Offset pos = details.localPosition;
                      transformCtrl.value = Matrix4.identity()
                        ..translateByDouble(-pos.dx * 1.5, -pos.dy * 1.5, 0, 1)
                        ..scaleByDouble(2.5, 2.5, 1, 1);
                    }
                  },
                  child: InteractiveViewer(
                    transformationController: transformCtrl,
                    minScale: 1.0,
                    maxScale: 5.0,
                    child: ProgressiveImage(
                      fullPath: fullPath,
                      semanticLabel: '${widget.book.title} 第 ${index + 1} 頁',
                    ),
                  ),
                );
              },
            ),
            if (_currentIndex > 0 && notSinglePageBook)
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: _PageNavButton(
                  icon: Icons.chevron_left,
                  tooltip: '上一頁',
                  onTap: () => _goToPage(_currentIndex - 1),
                ),
              ),
            if (_currentIndex < pageCount - 1 && notSinglePageBook)
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                child: _PageNavButton(
                  icon: Icons.chevron_right,
                  tooltip: '下一頁',
                  onTap: () => _goToPage(_currentIndex + 1),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PageNavButton extends StatelessWidget {
  const _PageNavButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton.filledTonal(
        tooltip: tooltip,
        onPressed: onTap,
        icon: Icon(icon, size: 32),
        style: IconButton.styleFrom(
          minimumSize: const Size(48, 48),
        ),
      ),
    );
  }
}
