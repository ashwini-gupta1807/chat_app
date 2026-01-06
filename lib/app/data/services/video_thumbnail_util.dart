import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class VideoThumbnailUtil {
  static Future<String?> generate(String videoPath) async {
    final Directory dir = await getTemporaryDirectory();

    final String? thumbPath = await VideoThumbnail.thumbnailFile(
      video: videoPath,
      thumbnailPath: dir.path,
      imageFormat: ImageFormat.PNG,
      maxHeight: 200,
      quality: 75,
    );

    return thumbPath;
  }
}
