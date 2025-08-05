import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:image_picker_web/image_picker_web.dart';
import '../service/image_merge_service.dart';

class FrameEditorScreen extends StatefulWidget {
  const FrameEditorScreen({super.key});

  @override
  State<FrameEditorScreen> createState() => _FrameEditorScreenState();
}

class _FrameEditorScreenState extends State<FrameEditorScreen> {
  Uint8List? _photoBytes;
  Uint8List? _frameBytes;
  Uint8List? _mergedImage;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _photoBytes = ModalRoute.of(context)?.settings.arguments as Uint8List?;
  }

  Future<void> _pickFrameImage() async {
    final frame = await ImagePickerWeb.getImageAsBytes();
    if (frame != null) {
      setState(() => _frameBytes = frame);
    }
  }

  Future<void> _mergeImages() async {
    if (_photoBytes == null || _frameBytes == null) return;
    final merged = await ImageMergeService.mergeImages(_photoBytes!, _frameBytes!);
    setState(() => _mergedImage = merged);
  }

  void _next() {
    if (_mergedImage != null) {
      Navigator.pushNamed(context, '/upload', arguments: _mergedImage);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gabungkan gambar dulu')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambahkan Frame')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (_mergedImage != null)
              Image.memory(_mergedImage!, height: 300)
            else if (_photoBytes != null)
              Image.memory(_photoBytes!, height: 300),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _pickFrameImage,
              child: const Text('Pilih Frame PNG'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _mergeImages,
              child: const Text('Gabungkan Gambar'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _next,
              child: const Text('Lanjut Upload Drive'),
            ),
          ],
        ),
      ),
    );
  }
}
