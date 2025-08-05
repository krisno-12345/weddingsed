import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QRShareScreen extends StatelessWidget {
  const QRShareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String? driveLink = ModalRoute.of(context)?.settings.arguments as String?;

    return Scaffold(
      appBar: AppBar(title: const Text('Bagikan QR Code')),
      body: driveLink == null
          ? const Center(child: Text('Tidak ada link untuk ditampilkan'))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Tautan Unduhan:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SelectableText(
              driveLink,
              style: const TextStyle(color: Colors.blue),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            QrImageView(
              data: driveLink,
              version: QrVersions.auto,
              size: 250.0,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                    context, '/photo', (route) => false);
              },
              icon: const Icon(Icons.restart_alt),
              label: const Text('Proses Gambar Baru'),
            ),
          ],
        ),
      ),
    );
  }
}
