import 'package:flutter/material.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'components/floating_menu.dart';
import 'components/top_toolbar.dart';
import 'components/tools_panel.dart';

// overlayMain removed; it is now in main.dart

class OverlayWidget extends StatefulWidget {
  const OverlayWidget({super.key});

  @override
  State<OverlayWidget> createState() => _OverlayWidgetState();
}

class _OverlayWidgetState extends State<OverlayWidget> {
  bool isExpanded = false; // Controls Floating Menu / Top Toolbar visibility
  bool isRecording = false;
  bool isToolsOpen = false; // Controls AI Tools Panel

  @override
  void initState() {
    super.initState();
    FlutterOverlayWindow.overlayListener.listen((event) {
      if (event == 'RECORDING_STARTED') {
        setState(() => isRecording = true);
      } else if (event == 'RECORDING_STOPPED') {
        setState(() => isRecording = false);
      }
    });
  }

  void _updateOverlaySize() async {
    if (isExpanded || isToolsOpen) {
      await FlutterOverlayWindow.resizeOverlay(1080, 2400, false);
    } else {
      await FlutterOverlayWindow.resizeOverlay(150, 150, true);
    }
  }

  void _toggleMenu() async {
    setState(() {
      isExpanded = !isExpanded;
      // If closing menu, also close tools?
      if (!isExpanded) isToolsOpen = false;
    });
    _updateOverlaySize();
  }

  void _handleAction(String action) async {
    print("Overlay Action: $action");

    if (action == 'record') {
      setState(() => isRecording = !isRecording);
      // In a real app, send to native
    } else if (action == 'tools') {
      setState(() {
        isToolsOpen = true;
        // Ensure we are expanded so we have full screen real estate
        if (!isExpanded) isExpanded = true;
      });
      _updateOverlaySize();
      return; // Don't send 'TOOLS' to native yet if we handle it internally
    } else if (action == 'exit') {
      await FlutterOverlayWindow.closeOverlay();
      return;
    }

    await FlutterOverlayWindow.shareData(action.toUpperCase());
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          // Top Toolbar
          if (isExpanded && !isToolsOpen)
            Positioned(
              top: 40,
              left: 0,
              right: 0,
              child: TopToolbar(
                isRecording: isRecording,
                onAction: _handleAction,
              ),
            ),

          // Floating Menu
          // Hidden when Tools Panel is open to avoid clutter?
          // Ref App.tsx: TopToolbar and FloatingMenu are BEHIND Tools Panel.
          if (!isToolsOpen)
            Positioned(
              right: 16,
              bottom: isExpanded ? 32 : 0,
              child: FloatingMenu(
                isRecording: isRecording,
                isExpanded: isExpanded,
                onAction: _handleAction,
                onToggle: _toggleMenu,
              ),
            ),

          // Tools Panel (AI Game Sense)
          if (isToolsOpen)
            Positioned.fill(
              child: ToolsPanel(
                onClose: () {
                  setState(() => isToolsOpen = false);
                  _updateOverlaySize();
                },
                onAnalyze: () {
                  // Re-run analysis logic inside ToolsPanel or trigger service
                },
              ),
            ),
        ],
      ),
    );
  }
}
