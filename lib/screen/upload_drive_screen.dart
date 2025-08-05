import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../service/drive_upload_service.dart';

class UploadDriveScreen extends StatefulWidget {
  const UploadDriveScreen({super.key});

  @override
  State<UploadDriveScreen> createState() => _UploadDriveScreenState();
}

class _UploadDriveScreenState extends State<UploadDriveScreen> {
  Uint8List? _finalImageBytes;
  String? _shareLink;
  bool _isUploading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _finalImageBytes = ModalRoute.of(context)?.settings.arguments as Uint8List?;
  }

  Future<void> _uploadToDrive() async {
    if (_finalImageBytes == null) return;

    setState(() => _isUploading = true);

    final uploader = DriveUploadService();
    final link = await DriveUploadService.uploadImageToDrive(_finalImageBytes!);


    setState(() {
      _shareLink = link;
      _isUploading = false;
    });

    if (link != null) {
      Navigator.pushNamed(
        context,
        '/qr',
        arguments: link,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal mengunggah ke Google Drive')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload ke Google Drive')),
      body: Center(
        child: _isUploading
            ? const CircularProgressIndicator()
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_finalImageBytes != null)
              Image.memory(_finalImageBytes!, height: 250),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _uploadToDrive,
              icon: const Icon(Icons.cloud_upload),
              label: const Text('Upload ke Google Drive'),
            ),
          ],
        ),
      ),
    );
  }
}
