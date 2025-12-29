import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/dashboard_screen.dart';
import 'overlay/overlay_entry_point.dart'; // Import the new OverlayWidget location
import 'core/app_theme.dart';
import 'controllers/recording_controller.dart';

void main() {
  // Register controller globally BEFORE running the app
  Get.put(RecordingController());
  runApp(const MyApp());
}

@pragma("vm:entry-point")
void overlayMain() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: OverlayWidget(), // Use the NEW OverlayWidget
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ScreenCast Pro',
      theme: AppTheme.darkTheme,
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
