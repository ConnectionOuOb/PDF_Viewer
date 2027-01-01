import 'package:flutter/material.dart';

class Page20 extends StatelessWidget {
  const Page20({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          '喫茶易僅在網頁版提供嵌入檢視。請改用瀏覽器開啟本站。',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
