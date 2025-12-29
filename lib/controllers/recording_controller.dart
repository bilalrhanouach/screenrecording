import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:intl/intl.dart';
import '../widgets/save_recording_dialog.dart';
import '../core/native_bridge.dart';
import '../core/permission_service.dart';

class RecordingController extends GetxController {
  final RxBool isRecording = false.obs;
  final RxBool isPaused = false.obs;
  final RxBool isCountingDown = false.obs;
  final Rx<Duration> recordingDuration = Duration.zero.obs;
  final RxString resolution = "1080p".obs;
  final RxString frameRate = "60 FPS".obs;
  final RxString bitrate = "Auto".obs;
  final RxString orientation = "Auto".obs;

  final RxBool internalAudioEnabled = true.obs;
  final RxBool micEnabled = false.obs;
  final RxDouble micVolume = 80.0.obs;

  final RxBool showTouchesEnabled = false.obs;
  final RxBool cameraFaceCamEnabled = false.obs;
  final RxString countdown = "3s".obs;

  // Track if overlay is enabled manually (persistent) or just for recording
  final RxBool isOverlayEnabled = false.obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
    /*
    try {
      FlutterOverlayWindow.overlayListener.listen((data) {
        if (data == 'STOP') {
          stopRecording();
        } else if (data == 'PAUSE') {
          if (isPaused.value) {
            resumeRecording();
          } else {
            pauseRecording();
          }
        }
      }, onError: (err) {
        print("Overlay Listener Error: $err");
      });
    } catch (e) {
      print("Failed to listen to overlay: $e");
    }
    */
    // Keeping it commented out for now as I suspect the EventChannel itself is crashing native side on connect.
    // If I uncomment it, it might crash again.
    // Let's verify if I can record WITHOUT the listener first.
    // If recording works, I'll know the core functionality is fine.
    // The listener is for the OVERLAY controls.
    // I should test if I can start recording.
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    resolution.value = prefs.getString('resolution') ?? "1080p";
    frameRate.value = prefs.getString('frameRate') ?? "60 FPS";
    bitrate.value = prefs.getString('bitrate') ?? "Auto";
    orientation.value = prefs.getString('orientation') ?? "Auto";

    internalAudioEnabled.value = prefs.getBool('internalAudio') ?? true;
    micEnabled.value = prefs.getBool('micEnabled') ?? false;
    micVolume.value = prefs.getDouble('micVolume') ?? 80.0;

    showTouchesEnabled.value = prefs.getBool('showTouches') ?? false;
    cameraFaceCamEnabled.value = prefs.getBool('cameraFaceCam') ?? false;
    countdown.value = prefs.getString('countdown') ?? "3s";
  }

  // --- Setters with Persistence ---

  void updateSetting<T>(String key, T value, Rx<T> observable) {
    observable.value = value;
    _saveSetting(key, value);
  }

  Future<void> _saveSetting(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is String) prefs.setString(key, value);
    if (value is bool) prefs.setBool(key, value);
    if (value is int) prefs.setInt(key, value);
    if (value is double) prefs.setDouble(key, value);
  }

  Future<void> prepareRecording() async {
    // 1. Request Permissions
    bool hasPermissions = await PermissionService.requestRecordingPermissions();
    if (!hasPermissions) {
      Get.snackbar("Permission Denied",
          "Microphone and Notification permissions are required.");
      return;
    }

    // 2. Start Countdown
    isCountingDown.value = true;
  }

  Future<void> startRecordingNow() async {
    isCountingDown.value = false;

    // 3. Load Config
    String resString = resolution.value.replaceAll("p", "");
    String finalRes = "1080x2400"; // default
    if (resString == "720") finalRes = "720x1280";
    if (resString == "480") finalRes = "480x854";

    int fpsValue =
        int.tryParse(frameRate.value.replaceAll(RegExp(r'[^0-9]'), '')) ?? 60;

    int bitrateValue = 12000000; // 12 Mbps default
    // Simplified logic for bitrate, can be expanded

    // Determine Audio Mode
    // Mapping internal logic to Plugin's expected values
    String bridgeAudioMode =
        (internalAudioEnabled.value || micEnabled.value) ? "VOICE" : "NONE";

    // 4. Start Native Service
    try {
      bool started = await NativeBridge.startRecording(
        resolution: finalRes,
        fps: fpsValue,
        bitrate: bitrateValue,
        audioMode: bridgeAudioMode,
      );
      if (started) {
        isRecording.value = true;
        _startTimer();

        // Ensure overlay is shown for control
        // We do not force isOverlayEnabled=true here unless we want it to persist after stop.
        // But for consistency let's call showOverlay which handles permission checks.
        // await showOverlay(); // DIAGNOSTIC: Commented out to isolate crash

        // Notify overlay about state
        await FlutterOverlayWindow.shareData('RECORDING_STARTED');
      } else {
        Get.snackbar("Recording Failed", "Could not start screen recording.");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to start recording: $e");
    }
  }

  Future<void> stopRecording() async {
    try {
      String path = await NativeBridge.stopRecording();
      isRecording.value = false;
      isPaused.value = false;
      _stopTimer();

      // Close overlay ONLY if it wasn't manually enabled by the user in Tools
      if (!isOverlayEnabled.value) {
        await FlutterOverlayWindow.closeOverlay();
      } else {
        await FlutterOverlayWindow.shareData('RECORDING_STOPPED');
      }

      if (path.isNotEmpty) {
        _showSaveDialog(path);
      } else {
        Get.snackbar("Error", "Recording failed or path empty.");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to stop recording: $e");
    }
  }

  void _showSaveDialog(String initialPath) {
    // Generate default name: Recording yyyy-MM-dd HH-mm
    String defaultName =
        "Recording ${DateFormat('yyyy-MM-dd HH-mm').format(DateTime.now())}";

    Get.dialog(
      SaveRecordingDialog(
        initialName: defaultName,
        onSave: (newName) async {
          // 1. Check/Handle Duplicates
          // 2. Rename/Move file
          // 3. Navigate/Show Success

          try {
            File tempFile = File(initialPath);
            String dir = p.dirname(initialPath);
            String ext = p.extension(initialPath);
            if (ext.isEmpty) ext = ".mp4"; // Fallback assumption

            String finalPath = p.join(dir, "$newName$ext");

            // Handle duplicates
            int counter = 2;
            while (await File(finalPath).exists()) {
              finalPath = p.join(dir, "$newName ($counter)$ext");
              counter++;
            }

            await tempFile.rename(finalPath);

            Get.back(); // Close dialog
            Get.snackbar(
                "Saved", "Recording saved as ${p.basename(finalPath)}");
            // Navigation: Stay on dashboard as per simple flow or navigate if requested.
            // User: "Save persists the file and navigates back to the dashboard"
            // We are likely ALREADY on the dashboard if we just stopped recording from overlay ??
            // If we are in the app, we are on ToolsScreen.
            // If we were in background (overlay), app might open? Dialog needs context.
            // Get.dialog uses overlay context, so it should show on top of whatever is there.
          } catch (e) {
            Get.snackbar("Error", "Failed to save file: $e");
          }
        },
        onDiscard: () async {
          try {
            final file = File(initialPath);
            if (await file.exists()) {
              await file.delete();
            }
            Get.back(); // Close dialog
            Get.snackbar("Discarded", "Recording deleted.");
          } catch (e) {
            Get.snackbar("Error", "Failed to delete file: $e");
          }
        },
        onCancel: () {
          // Keep file, just close dialog
          Get.back();
        },
      ),
      barrierDismissible: false, // User must choose an action
    );
  }

  Future<void> pauseRecording() async {
    try {
      await NativeBridge.pauseRecording();
      isPaused.value = true;
      _timer?.cancel();
    } catch (e) {
      Get.snackbar("Error", "Failed to pause: $e");
    }
  }

  Future<void> resumeRecording() async {
    try {
      await NativeBridge.resumeRecording();
      isPaused.value = false;
      _startTimer(resume: true);
    } catch (e) {
      Get.snackbar("Error", "Failed to resume: $e");
    }
  }

  void _startTimer({bool resume = false}) {
    if (!resume) {
      recordingDuration.value = Duration.zero;
      _stopTimer();
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      recordingDuration.value += const Duration(seconds: 1);
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  String get formattedDuration {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes =
        twoDigits(recordingDuration.value.inMinutes.remainder(60));
    String twoDigitSeconds =
        twoDigits(recordingDuration.value.inSeconds.remainder(60));
    return "${twoDigits(recordingDuration.value.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
  }

  // Public method to show overlay (called by Tools Screen or Start Recording)
  Future<void> showOverlay() async {
    if (await FlutterOverlayWindow.isPermissionGranted()) {
      // Logic for initial size: Collapsed Bubble
      await FlutterOverlayWindow.showOverlay(
        enableDrag: false,
        overlayTitle: "Screen Recorder",
        overlayContent: "Tools Active",
        flag: OverlayFlag.defaultFlag,
        alignment: OverlayAlignment.centerRight,
        visibility: NotificationVisibility.visibilitySecret,
        positionGravity: PositionGravity.auto,
        height: 150, // Small square for collapsed bubble
        width: 150,
      );
      // We don't necessarily set isOverlayEnabled=true here if called by record,
      // but if called explicitly by toggle we might want to track it.
      // However, for simplicity, let's say if you see it, it is 'enabled'.
      // But we need to distinguish "Auto-shown by Record" vs "Manually shown".
      // Let's assume this method is the "Mechanism to Show".
      // The caller sets isOverlayEnabled if it's a manual toggle.
    } else {
      await FlutterOverlayWindow.requestPermission();
    }
  }

  Future<void> closeOverlay() async {
    await FlutterOverlayWindow.closeOverlay();
    isOverlayEnabled.value = false;
  }
}
