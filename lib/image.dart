import 'package:flutter/material.dart';

class ProgressiveImage extends StatelessWidget {
  const ProgressiveImage({
    super.key,
    required this.fullPath,
    required this.semanticLabel,
  });

  final String fullPath;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      fullPath,
      fit: BoxFit.contain,
      gaplessPlayback: true,
      semanticLabel: semanticLabel,
      frameBuilder: (BuildContext context, Widget child, int? frame, bool sync) {
        if (sync || frame != null) {
          return child;
        }
        return const Center(child: CircularProgressIndicator());
      },
      errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              '無法載入頁面。請確認教材圖片存在後再試。',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        );
      },
    );
  }
}
