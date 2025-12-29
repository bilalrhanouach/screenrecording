import 'package:flutter/services.dart';

/// FloatingWindowChannel - Method channel for floating window overlay control.
///
/// Communicates with the Android FloatingWindowService to:
/// - Start/stop the floating overlay window
/// - Receive button tap events (REC, Stop, Close)
///
/// Channel name must match Android side: 'com.example.screenrecord/floating'
class FloatingWindowChannel {
  // Channel name matches FloatingWindowService.METHOD_CHANNEL_NAME
  static const platform = MethodChannel('com.example.screenrecord/floating');

  /// Starts the floating window overlay service.
  ///
  /// Launches the FloatingWindowService which displays draggable
  /// recording control buttons on top of other apps.
  static Future<void> startFloatingWindow() async {
    try {
      await platform.invokeMethod('startFloatingWindow');
    } on PlatformException catch (e) {
      print('Error starting floating window: ${e.message}');
    } catch (e) {
      print('Error starting floating window: $e');
    }
  }

  /// Stops the floating window overlay service.
  ///
  /// Removes the floating buttons from the screen and stops
  /// the foreground service.
  static Future<void> stopFloatingWindow() async {
    try {
      await platform.invokeMethod('stopFloatingWindow');
    } on PlatformException catch (e) {
      print('Error stopping floating window: ${e.message}');
    } catch (e) {
      print('Error stopping floating window: $e');
    }
  }

  /// Checks if the floating window is currently visible.
  ///
  /// Returns true if the overlay is active, false otherwise.
  static Future<bool> isFloatingWindowVisible() async {
    try {
      final bool result =
          await platform.invokeMethod('isFloatingWindowVisible');
      return result;
    } on PlatformException catch (e) {
      print('Error checking floating window visibility: ${e.message}');
      return false;
    } catch (e) {
      print('Error checking floating window visibility: $e');
      return false;
    }
  }

  /// Sets up callback listener for button tap events from the floating window.
  ///
  /// [onButtonTapped] is called when a floating button is tapped.
  /// Button IDs: 'startRecording', 'stopRecording', 'close'
  ///
  /// Example:
  /// ```dart
  /// FloatingWindowChannel.setupCallbackListener((buttonId) {
  ///   switch (buttonId) {
  ///     case 'startRecording':
  ///       // Handle start recording
  ///       break;
  ///     case 'stopRecording':
  ///       // Handle stop recording
  ///       break;
  ///   }
  /// });
  /// ```
  static void setupCallbackListener(Function(String) onButtonTapped) {
    platform.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'startRecording':
          onButtonTapped('startRecording');
          break;
        case 'stopRecording':
          onButtonTapped('stopRecording');
          break;
        case 'onOverlayPermissionDenied':
          onButtonTapped('onOverlayPermissionDenied');
          break;
        case 'onFloatingButtonTapped':
          // Generic button tap event with button ID as argument
          final String buttonId = call.arguments as String? ?? '';
          onButtonTapped(buttonId);
          break;
        default:
          print('Unknown method call from floating window: ${call.method}');
      }
      return null;
    });
  }

  /// Requests the overlay permission from Android settings
  static Future<void> requestOverlayPermission() async {
    try {
      await platform.invokeMethod('requestOverlayPermission');
    } on PlatformException catch (e) {
      print('Error requesting overlay permission: ${e.message}');
    }
  }

  /// Removes the callback listener.
  ///
  /// Call this when you no longer need to receive button tap events,
  /// e.g., when disposing a widget.
  static void removeCallbackListener() {
    platform.setMethodCallHandler(null);
  }
}
