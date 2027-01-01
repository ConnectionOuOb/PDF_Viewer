import 'dart:ui_web' as ui;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:web/web.dart' as web;

const String iframeSrc = 'https://connectionouob.github.io/TeaHexagram/';

bool _factoryRegistered = false;

void _ensureFactory() {
  if (_factoryRegistered) {
    return;
  }
  ui.platformViewRegistry.registerViewFactory('teaHexagramFrame', (int viewId) {
    final web.HTMLIFrameElement iframe = web.HTMLIFrameElement()
      ..src = iframeSrc
      ..title = '喫茶易'
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%'
      ..setAttribute(
        'sandbox',
        'allow-scripts allow-forms allow-popups allow-popups-to-escape-sandbox',
      )
      ..setAttribute('referrerpolicy', 'no-referrer')
      ..setAttribute('loading', 'lazy');
    return iframe;
  });
  _factoryRegistered = true;
}

class Page20 extends StatelessWidget {
  const Page20({super.key});

  Future<void> _openExternal(BuildContext context) async {
    final bool launched = await launchUrl(
      Uri.parse(iframeSrc),
      mode: LaunchMode.externalApplication,
    );
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('無法開啟喫茶易。請檢查網路後再試一次。')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    _ensureFactory();
    return Column(
      children: [
        Material(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: ListTile(
            dense: true,
            title: const Text('若嵌入檢視無法顯示，請改在新分頁開啟。'),
            trailing: TextButton(
              onPressed: () => _openExternal(context),
              child: const Text('新分頁開啟'),
            ),
          ),
        ),
        const Expanded(child: HtmlElementView(viewType: 'teaHexagramFrame')),
      ],
    );
  }
}
