import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'screen/home_screen.dart';
import 'screen/login_google_screen.dart';
import 'screen/photo_picker_screen.dart';
import 'screen/frame_editor_screen.dart';
import 'screen/upload_drive_screen.dart';
import 'screen/qr_share_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const WeddingSedApp());
}

class WeddingSedApp extends StatelessWidget {
  const WeddingSedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WeddingSed',
      theme: ThemeData(primarySwatch: Colors.pink),
      initialRoute: '/home', // ⬅️ langsung ke home
      routes: {
        '/login': (_) => const LoginGoogleScreen(),
        '/home': (_) => const HomeScreen(),
        '/photo': (_) => const PhotoPickerScreen(),
        '/frame': (_) => const FrameEditorScreen(),
        '/upload': (_) => const UploadDriveScreen(),
        '/qr': (_) => const QRShareScreen(),
      },
    );
  }
}
