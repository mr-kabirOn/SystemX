import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Draws a home-screen shortcut icon: [glyph] in [color] on the app's dark
/// card color, as a square PNG for an adaptive icon. The glyph stays inside
/// the middle 66%, the part every launcher mask keeps.
Future<Uint8List> shortcutIconPng(IconData glyph, Color color, {int size = 432}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final s = size.toDouble();
  canvas.drawRect(Rect.fromLTWH(0, 0, s, s), Paint()..color = const Color(0xFF141928));
  final painter = TextPainter(
    text: TextSpan(
      text: String.fromCharCode(glyph.codePoint),
      style: TextStyle(
        fontFamily: glyph.fontFamily,
        package: glyph.fontPackage,
        fontSize: s * 0.40,
        color: color,
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  painter.paint(canvas, Offset((s - painter.width) / 2, (s - painter.height) / 2));
  final image = await recorder.endRecording().toImage(size, size);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return bytes!.buffer.asUint8List();
}
