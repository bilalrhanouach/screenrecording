import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';

class PermissionService {
  static Future<bool> requestRecordingPermissions() async {
    if (!Platform.isAndroid) return false;

    // 1. Microphone
    var micStatus = await Permission.microphone.status;
    if (!micStatus.isGranted) {
      micStatus = await Permission.microphone.request();
      if (!micStatus.isGranted) return false;
    }

    // 2. Notification (Android 13+)
    if (await _isAndroid13OrHigher()) {
      var notifStatus = await Permission.notification.status;
      if (!notifStatus.isGranted) {
        notifStatus = await Permission.notification.request();
        if (!notifStatus.isGranted) {
          // Notifications are crucial for foreground service but app can might run without visible one if user denied?
          // Usually better to warn. proceeding for now.
        }
      }
    }

    // 3. Storage / Photos
    // Android 13+ (API 33) uses READ_MEDIA_VIDEO
    if (await _isAndroid13OrHigher()) {
      final videoStatus = await Permission.videos.request();
      if (!videoStatus.isGranted) {
        // Try photos just in case or warn?
        // Not blocking start recording, but gallery won't work.
      }
    } else {
      // Android < 13 uses READ_EXTERNAL_STORAGE
      final storageStatus = await Permission.storage.request();
      if (!storageStatus.isGranted) {
        // Check if permanent denied
      }
    }

    return true;
  }

  static Future<bool> _isAndroid13OrHigher() async {
    final androidInfo = await DeviceInfoPlugin().androidInfo;
    return androidInfo.version.sdkInt >= 33;
  }

  static Future<bool> openSettings() async {
    return openAppSettings();
  }
}
