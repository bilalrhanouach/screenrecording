import 'dart:async';
import 'package:flutter/services.dart';

class FlutterScreenRecording {
  // Matches the reference channel name
  static const MethodChannel _channel =
      MethodChannel('flutter_screen_recording');

  static Future<bool> startRecordScreen(String name,
      {String? titleNotification,
      String? messageNotification,
      int? width,
      int? height,
      int? bitrate,
      int? fps}) async {
    try {
      if (titleNotification == null) {
        titleNotification = "";
      }
      if (messageNotification == null) {
        messageNotification = "";
      }

      // Invoking the method on the native side (which we will implement next)
      final bool start = await _channel.invokeMethod('startRecordScreen', {
        "name": name,
        "audio": false,
        "title": titleNotification,
        "message": messageNotification,
        "width": width,
        "height": height,
        "bitrate": bitrate,
        "fps": fps,
      });

      return start;
    } catch (err) {
      print("FlutterScreenRecording startRecordScreen error: $err");
      return false;
    }
  }

  static Future<bool> startRecordScreenAndAudio(String name,
      {String? titleNotification,
      String? messageNotification,
      int? width,
      int? height,
      int? bitrate,
      int? fps}) async {
    try {
      if (titleNotification == null) {
        titleNotification = "";
      }
      if (messageNotification == null) {
        messageNotification = "";
      }

      final bool start = await _channel.invokeMethod('startRecordScreen', {
        "name": name,
        "audio": true,
        "title": titleNotification,
        "message": messageNotification,
        "width": width,
        "height": height,
        "bitrate": bitrate,
        "fps": fps,
      });

      return start;
    } catch (err) {
      print("FlutterScreenRecording startRecordScreenAndAudio error: $err");
      return false;
    }
  }

  static Future<String> get stopRecordScreen async {
    try {
      final String path = await _channel.invokeMethod('stopRecordScreen');
      return path;
    } catch (err) {
      print("FlutterScreenRecording stopRecordScreen error: $err");
      return "";
    }
  }
}
