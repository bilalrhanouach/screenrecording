import 'package:flutter/material.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'dart:ui';
import 'dart:async';
import '../core/design_tokens.dart';

class RecordingOverlay extends StatefulWidget {
  const RecordingOverlay({Key? key}) : super(key: key);

  @override
  State<RecordingOverlay> createState() => _RecordingOverlayState();
}

class _RecordingOverlayState extends State<RecordingOverlay> {
  // Use new FAB design colors
  Color get kPrimaryColor =>
      ColorTokens.fabPrimaryRestStart; // Blue instead of green
  Color get kDangerColor => ColorTokens.fabDangerRest; // Red for stop
  Color get kSuccessColor => ColorTokens.fabSuccessRest; // Green for play
  Color kSurfaceDark = const Color(0xFF111813).withOpacity(0.8);
  bool _isCollapsed = false;
  Duration _duration = Duration.zero;
  Timer? _timer;
  bool _isPaused = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
    FlutterOverlayWindow.overlayListener.listen((event) {
      if (event is String) {
        // handle events if any
      }
    });
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted && !_isPaused) {
        setState(() {
          _duration += const Duration(seconds: 1);
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formattedDuration {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(_duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(_duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds"; // HH:MM:SS if needed, keeping short for badge
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          // Main Container
          // We align to the right center as per design
          if (!_isCollapsed)
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment
                      .start, // Align top so badge is slightly above or centered? Design shows badge next to it.
                  // Actually design shows Timer Badge separate and Control Pill separate but grouped.
                  // Let's us Column for vertical stacking or Row for horizontal.
                  // HTML: flex flex-col items-end gap-3.
                  children: [
                    // Timer Badge (Left of the pill or Top? HTML says items-end, flex-col. So Timer is ABOVE Pill? No, "flex flex-col items-end gap-3" implies vertical stack)
                    // HTML structure:
                    // div (flex-col items-end)
                    //   div (Timer Badge)
                    //   div (Control Pill)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // TIMER BADGE - Now using blue gradient
                        Container(
                          margin: const EdgeInsets.only(bottom: 12, right: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                ColorTokens.fabPrimaryRestStart,
                                ColorTokens.fabPrimaryRestEnd,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: ShadowTokens.fabSecondaryRest,
                            border: Border.all(
                                color: Colors.white.withOpacity(0.2)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Pulsing Recording Dot
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: _isPaused
                                      ? ColorTokens.warningOrange
                                      : Colors.white,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _formattedDuration,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'monospace',
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // CONTROL PILL
                        ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              width: 68,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                color: const Color(0xFF111813).withOpacity(0.8),
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.1)),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.5),
                                      blurRadius: 20)
                                ],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Play/Resume button (Blue/Cyan)
                                  _buildPlayButton(),
                                  const SizedBox(height: 16),

                                  // Pause button (Gray)
                                  _buildPauseButton(),
                                  const SizedBox(height: 16),

                                  // Stop button (Red)
                                  _buildStopButton(),

                                  const SizedBox(height: 12),

                                  // Handle / Collapse
                                  GestureDetector(
                                    onTap: () {
                                      setState(() => _isCollapsed = true);
                                      FlutterOverlayWindow.resizeOverlay(
                                          100, 150, true); // Resize smaller
                                    },
                                    child: Container(
                                      width: 32,
                                      height: 4,
                                      decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.2),
                                          borderRadius:
                                              BorderRadius.circular(2)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

          // Collapsed State (Ghosted) - Left Side? Or same side contracted?
          // HTML design shows "Collapsed State ... absolute left-0".
          // The user probably wants it to support collapsing.
          if (_isCollapsed)
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: () {
                  setState(() => _isCollapsed = false);
                  // Resize to default/needed size.
                  // Since we want full interaction on right side, possibly:
                  FlutterOverlayWindow.resizeOverlay(200, 400, true);
                },
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF111813).withOpacity(0.6),
                    borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(24),
                        bottomRight: Radius.circular(24)),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),
                  child: Center(
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            ColorTokens.fabPrimaryRestStart,
                            ColorTokens.fabPrimaryRestEnd,
                          ],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: ColorTokens.fabPrimaryRestStart
                                  .withOpacity(0.6),
                              blurRadius: 10)
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPlayButton() {
    return GestureDetector(
      onTap: () {
        if (_isPaused) {
          setState(() => _isPaused = false);
          FlutterOverlayWindow.shareData('RESUME');
        }
      },
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              ColorTokens.fabSuccessRest,
              ColorTokens.fabSuccessHover,
            ],
          ),
          shape: BoxShape.circle,
          boxShadow: ShadowTokens.fabSmallRest,
        ),
        child: const Icon(Icons.play_arrow, color: Colors.white, size: 24),
      ),
    );
  }

  Widget _buildPauseButton() {
    return GestureDetector(
      onTap: () {
        setState(() => _isPaused = !_isPaused);
        FlutterOverlayWindow.shareData('PAUSE');
      },
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color:
              _isPaused ? ColorTokens.warningOrange : ColorTokens.surfaceDark,
          shape: BoxShape.circle,
          boxShadow: ShadowTokens.fabSmallRest,
        ),
        child: Icon(
          _isPaused ? Icons.pause : Icons.pause,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }

  Widget _buildStopButton() {
    return GestureDetector(
      onTap: () {
        FlutterOverlayWindow.shareData('STOP');
      },
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: ColorTokens.fabDangerRest,
          shape: BoxShape.circle,
          boxShadow: ShadowTokens.fabSecondaryRest,
        ),
        child: const Icon(Icons.close, color: Colors.white, size: 28),
      ),
    );
  }
}
