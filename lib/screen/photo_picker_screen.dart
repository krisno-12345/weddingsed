import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker_web/image_picker_web.dart';
import '../widget/photo_button.dart';


class PhotoPickerScreen extends StatefulWidget {
  const PhotoPickerScreen({super.key});

  @override
  State<PhotoPickerScreen> createState() => _PhotoPickerScreenState();
}

class _PhotoPickerScreenState extends State<PhotoPickerScreen> {
  Uint8List? _imageBytes;

  Future<void> _pickImageFromFileOrCamera() async {
    final fromPicker = await ImagePickerWeb.getImageAsBytes();
    if (fromPicker != null) {
      setState(() => _imageBytes = fromPicker);
    }
  }

  void _next() {
    if (_imageBytes != null) {
      Navigator.pushNamed(
        context,
        '/frame',
        arguments: _imageBytes,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih gambar terlebih dahulu')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Foto')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_imageBytes != null)
            Image.memory(_imageBytes!, height: 300)
          else
            const Icon(Icons.image, size: 100, color: Colors.grey),
          const SizedBox(height: 20),
          PhotoButton(
            onImageSelected: (img) {
              setState(() => _imageBytes = img);
            },
          ),

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _next,
            child: const Text('Lanjut Tambah Frame'),
          ),
        ],
      ),
    );
  }
}
