import 'dart:ui_web' as ui;
import 'package:flutter/material.dart';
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
      ..title = '茶、易經'
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%'
      ..setAttribute('sandbox', 'allow-scripts allow-same-origin allow-forms')
      ..setAttribute('referrerpolicy', 'no-referrer')
      ..setAttribute('loading', 'lazy');
    return iframe;
  });
  _factoryRegistered = true;
}

class Page20 extends StatelessWidget {
  const Page20({super.key});

  @override
  Widget build(BuildContext context) {
    _ensureFactory();
    return const HtmlElementView(viewType: 'teaHexagramFrame');
  }
}
