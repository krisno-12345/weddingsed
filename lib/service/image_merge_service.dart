import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

class ImageMergeService {
  static Future<Uint8List> mergeImages(Uint8List baseBytes, Uint8List frameBytes) async {
    final baseImage = await decodeImageFromList(baseBytes);
    final frameImage = await decodeImageFromList(frameBytes);

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);

    final size = Size(baseImage.width.toDouble(), baseImage.height.toDouble());

    canvas.drawImage(baseImage, Offset.zero, Paint());
    final paint = Paint();
    final frameSize = Size(frameImage.width.toDouble(), frameImage.height.toDouble());

    // Resize frame to match base
    canvas.drawImageRect(
      frameImage,
      Rect.fromLTWH(0, 0, frameSize.width, frameSize.height),
      Rect.fromLTWH(0, 0, size.width, size.height),
      paint,
    );

    final picture = recorder.endRecording();
    final img = await picture.toImage(size.width.toInt(), size.height.toInt());
    final pngBytes = await img.toByteData(format: ui.ImageByteFormat.png);

    return pngBytes!.buffer.asUint8List();
  }
}
