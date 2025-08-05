import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker_web/image_picker_web.dart';

class PhotoButton extends StatelessWidget {
  final Function(Uint8List) onImageSelected;

  const PhotoButton({super.key, required this.onImageSelected});

  Future<void> _pickImage() async {
    final pickedImage = await ImagePickerWeb.getImageAsBytes();
    if (pickedImage != null) {
      onImageSelected(pickedImage);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: _pickImage,
      icon: const Icon(Icons.photo_camera),
      label: const Text('Pilih Foto / Kamera'),
    );
  }
}
