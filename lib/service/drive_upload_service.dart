import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:google_sign_in/google_sign_in.dart';

class DriveUploadService {
  static final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['https://www.googleapis.com/auth/drive.file'],
  );

  static Future<String?> uploadImageToDrive(Uint8List imageBytes) async {
    try {
      // Coba login diam-diam
      GoogleSignInAccount? account = await _googleSignIn.signInSilently();

      // Kalau gagal, paksa login interaktif
      account ??= await _googleSignIn.signIn();
      if (account == null) {
        print('❌ Login gagal atau dibatalkan user.');
        return null;
      }

      // Ambil token
      final auth = await account.authentication;
      final accessToken = auth.accessToken;
      if (accessToken == null) {
        print('❌ Token akses tidak ditemukan.');
        return null;
      }

      final headers = {
        'Authorization': 'Bearer $accessToken',
        'Content-Type': 'application/json; charset=UTF-8',
      };

      final metadata = {
        'name': 'wedding_photo_${DateTime.now().millisecondsSinceEpoch}.png',
        'mimeType': 'image/png',
      };

      final uploadUrl = 'https://www.googleapis.com/upload/drive/v3/files?uploadType=multipart';
      final multipartBody = _buildMultipartBody(metadata, imageBytes);

      final response = await http.post(
        Uri.parse(uploadUrl),
        headers: {
          'Authorization': headers['Authorization']!,
          'Content-Type': 'multipart/related; boundary=foo_bar_baz',
        },
        body: multipartBody,
      );

      if (response.statusCode == 200) {
        final fileId = json.decode(response.body)['id'];
        print('✅ Upload berhasil. File ID: $fileId');
        return _createShareableLink(fileId, accessToken);
      } else {
        print('❌ Gagal upload ke Drive: ${response.statusCode}\n${response.body}');
        return null;
      }
    } catch (e) {
      print('❌ Exception saat upload: $e');
      return null;
    }
  }

  static Uint8List _buildMultipartBody(Map<String, dynamic> metadata, Uint8List imageBytes) {
    const boundary = 'foo_bar_baz';
    final metaPart = '--$boundary\r\n'
        'Content-Type: application/json; charset=UTF-8\r\n\r\n'
        '${json.encode(metadata)}\r\n';
    final filePart = '--$boundary\r\n'
        'Content-Type: image/png\r\n\r\n';
    final endPart = '\r\n--$boundary--';

    return Uint8List.fromList([
      ...utf8.encode(metaPart),
      ...imageBytes,
      ...utf8.encode(endPart),
    ]);
  }

  static Future<String?> _createShareableLink(String fileId, String accessToken) async {
    final permissionUrl = 'https://www.googleapis.com/drive/v3/files/$fileId/permissions';
    final permissionResponse = await http.post(
      Uri.parse(permissionUrl),
      headers: {
        'Authorization': 'Bearer $accessToken',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'role': 'reader',
        'type': 'anyone',
      }),
    );

    if (permissionResponse.statusCode == 200 || permissionResponse.statusCode == 204) {
      final link = 'https://drive.google.com/uc?id=$fileId';
      print('✅ Link dapat dibagikan: $link');
      return link;
    } else {
      print('❌ Gagal membuat link shareable: ${permissionResponse.body}');
      return null;
    }
  }
}
