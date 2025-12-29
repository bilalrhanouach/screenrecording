import 'package:flutter/services.dart';
import '../flutter_screen_recording.dart';
import 'package:intl/intl.dart';

class NativeBridge {
  static const MethodChannel _channel =
      MethodChannel('flutter_screen_recording');

  static Future<bool> startRecording({
    String resolution = "1080x2400",
    int fps = 30,
    int bitrate = 8000000,
    String audioMode = "VOICE",
  }) async {
    try {
      String timestamp = DateFormat("yyyyMMdd_HHmmss").format(DateTime.now());
      String name = "REC_$timestamp";

      int w = 1080;
      int h = 2400;
      try {
        if (resolution.contains("x")) {
          final parts = resolution.split("x");
          w = int.parse(parts[0]);
          h = int.parse(parts[1]);
        }
      } catch (_) {
        print("Error parsing resolution '$resolution', using default.");
      }

      // Use the new plugin wrapper
      if (audioMode == 'VOICE' || audioMode == 'BOTH') {
        return await FlutterScreenRecording.startRecordScreenAndAudio(name,
            width: w, height: h, bitrate: bitrate, fps: fps);
      } else {
        return await FlutterScreenRecording.startRecordScreen(name,
            width: w, height: h, bitrate: bitrate, fps: fps);
      }
    } catch (e) {
      print("Failed to start recording: '$e'.");
      return false;
    }
  }

  static Future<String> stopRecording() async {
    try {
      String path = await FlutterScreenRecording.stopRecordScreen;
      print("Recording stopped, saved to: $path");
      return path;
    } catch (e) {
      print("Failed to stop recording: '$e'.");
      return "";
    }
  }

  // Not supported in reference implementation yet
  static Future<bool> pauseRecording() async => false;
  static Future<bool> resumeRecording() async => false;
  static Future<bool> isServiceRunning() async => false;

  // The following methods didn't exist in the reference's plugin logic
  // but we can keep standard channel calls if we implement them in ScreenRecordPlugin.kt
  // However, for this refactor, I'm commenting them out or they will fail silently
  // unless we port the utility logic to the new Plugin class.

  static Future<void> openVideo(String path) async {
    // TODO: Re-implement in ScreenRecordPlugin if needed
    // or use a Flutter package like OpenFile
  }

  static Future<void> shareVideo(String path) async {
    // TODO: Re-implement or use Share_plus package
  }

  static Future<bool> renameVideo(String path, String newName) async {
    // TODO: Re-implement
    return false;
  }
}
