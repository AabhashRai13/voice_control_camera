import 'package:share_plus/share_plus.dart';

class ShareService {
  Future<void> shareVideo(String path) async {
    await Share.shareXFiles([XFile(path, mimeType: 'video/mp4')]);
  }
}
