import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/recording_controller.dart';
import '../core/design_tokens.dart';
import '../floating_window_channel.dart';
import 'gallery_screen.dart';
import 'tools_screen.dart';
import '../screens/settings_panel.dart';
import '../widgets/countdown_animation.dart';
import '../widgets/audio_source_tile.dart';
import '../widgets/recording_button.dart';
import '../widgets/recent_recording_card.dart';
import '../widgets/bottom_nav.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with WidgetsBindingObserver {
  final RecordingController controller = Get.find<RecordingController>();

  int _selectedIndex = 0;
  bool _floatingWindowActive = false;

  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _pageController = PageController(initialPage: _selectedIndex);

    // Set up floating window callback listener
    FloatingWindowChannel.setupCallbackListener(_handleFloatingButtonTap);
  }

  /// Handles button taps from the floating overlay
  void _handleFloatingButtonTap(String buttonId) {
    switch (buttonId) {
      case 'REC_TAPPED':
      case 'startRecording':
        if (!controller.isRecording.value) {
          controller.prepareRecording();
        }
        break;
      case 'STOP_TAPPED':
      case 'stopRecording':
        if (controller.isRecording.value) {
          controller.stopRecording();
        }
        break;
      case 'CLOSE_TAPPED':
        setState(() {
          _floatingWindowActive = false;
        });
        break;
      case 'onOverlayPermissionDenied':
        // Reset toggle state
        setState(() {
          _floatingWindowActive = false;
        });
        // Show permission dialog
        _showOverlayPermissionDialog();
        break;
    }
  }

  /// Shows a dialog prompting the user to grant overlay permission
  void _showOverlayPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: ColorTokens.surfaceDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(RadiusTokens.large),
          side: BorderSide(color: ColorTokens.borderDark, width: 1),
        ),
        title: Text(
          "Permission Required",
          style: TypographyTokens.titleMedium.copyWith(
            color: ColorTokens.textPrimary,
          ),
        ),
        content: Text(
          "To use the floating controls, you need to enable 'Display over other apps' in Settings.",
          style: TypographyTokens.bodyMedium.copyWith(
            color: ColorTokens.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: TypographyTokens.bodyBold.copyWith(
                color: ColorTokens.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              FloatingWindowChannel.requestOverlayPermission();
            },
            child: Text(
              "Open Settings",
              style: TypographyTokens.bodyBold.copyWith(
                color: ColorTokens.accentGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Toggles the floating overlay window on/off
  void _toggleFloatingWindow() async {
    setState(() {
      _floatingWindowActive = !_floatingWindowActive;
    });

    if (_floatingWindowActive) {
      await FloatingWindowChannel.startFloatingWindow();
    } else {
      await FloatingWindowChannel.stopFloatingWindow();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pageController.dispose();
    FloatingWindowChannel.removeCallbackListener();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // RecordingButton handles its own animations now
  }

  void _onPageChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onNavItemTapped(int index) {
    _pageController.animateToPage(
      index,
      duration: DurationTokens.normal,
      curve: CurveTokens.standard,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorTokens.backgroundDark,
      body: Stack(
        children: [
          // Main Body Content
          Positioned.fill(
            child: PageView(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              physics: const BouncingScrollPhysics(),
              children: [
                _buildHomeTab(context),
                const GalleryScreen(),
                const ToolsScreen(),
              ],
            ),
          ),

          // Floating Bottom Navigation
          Positioned(
            left: Spacing.spacing24,
            right: Spacing.spacing24,
            bottom: Spacing.spacing24,
            child: _buildFloatingNavBar(context),
          ),
        ],
      ),
    );
  }

  /// Builds the home tab with responsive layout.
  ///
  /// Layout constraints:
  /// - Portrait-only mode for MVP (landscape support planned for future)
  /// - SafeArea handles notch, status bar, and navigation bar
  /// - 32pt horizontal margins on screen edges
  /// - Responsive REC button size (min 140pt, max 200pt based on screen width)
  Widget _buildHomeTab(BuildContext context) {
    // Get screen dimensions for responsive sizing
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Calculate responsive REC button size (140pt min, 200pt max)
    // Use 40% of screen width, clamped to range
    final recButtonSize = (screenWidth * 0.4).clamp(140.0, 200.0);

    // Determine if compact layout is needed (small screens)
    final isCompactScreen = screenHeight < 700;

    return SafeArea(
      // Respect all safe areas: top (notch/status bar), bottom (home indicator)
      top: true,
      bottom: true,
      left: true,
      right: true,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(
          // Bottom padding for floating nav bar
          bottom: ComponentSizes.bottomNavHeight + Spacing.spacing32,
        ),
        child: Padding(
          // 32pt horizontal padding on screen edges
          padding: Spacing.horizontal32,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Header Section (full width)
              _buildHeader(context),

              // Header to Status Title: spacing_32
              SizedBox(
                  height:
                      isCompactScreen ? Spacing.spacing16 : Spacing.spacing32),

              // Status Title Section
              _buildStatusTitle(),

              // Status Title to REC: spacing_32 (or spacing_48 for larger screens)
              SizedBox(
                  height:
                      isCompactScreen ? Spacing.spacing24 : Spacing.spacing32),

              // REC Control Section - responsive size
              _buildPulseRecordButton(context, recButtonSize),

              // REC to Audio Tiles: spacing_32 or spacing_48
              SizedBox(
                  height:
                      isCompactScreen ? Spacing.spacing24 : Spacing.spacing32),

              // Audio Source Tiles Row
              _buildQuickToggles(context),

              // Audio Tiles to Recent Recording: spacing_24
              const SizedBox(height: Spacing.spacing24),

              // Recent Recording Card
              _buildRecentPreview(context),

              // Floating Controls Toggle
              const SizedBox(height: Spacing.spacing24),
              _buildFloatingControlsToggle(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: Spacing
          .vertical8, // Only vertical padding, horizontal comes from parent
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: Spacing.spacing8 + Spacing.spacing4, // 12pt
                height: Spacing.spacing8 + Spacing.spacing4, // 12pt
                decoration: const BoxDecoration(
                  color: ColorTokens.accentGreen,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(
                  width: Spacing.spacing8 + Spacing.spacing4), // 12pt
              Text(
                "STATUS",
                style: TypographyTokens.labelBold.copyWith(
                  color: ColorTokens.textPrimary,
                ),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: ColorTokens.surfaceDark,
              borderRadius: RadiusTokens.allLarge, // 12pt
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: ComponentSizes.formFieldHeight, // 48pt
                minHeight: ComponentSizes.formFieldHeight, // 48pt
              ),
              child: IconButton(
                icon: Icon(
                  Icons.settings_outlined,
                  size: ComponentSizes.iconSizeSmall, // 24pt
                ),
                color: ColorTokens.textPrimary,
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.transparent,
                    builder: (context) => const SettingsPanel(),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusTitle() {
    return Obx(() {
      final isRec = controller.isRecording.value;
      final isPaused = controller.isPaused.value;
      final isCountdown = controller.isCountingDown.value;

      String title = "Ready to Record";
      Color titleColor = ColorTokens.textPrimary;
      Widget subtitleWidget;
      String stateKey = "idle";

      if (isCountdown) {
        title = "Get Ready...";
        subtitleWidget = Text(
          "Starting soon...",
          style: TypographyTokens.bodyRegular.copyWith(
            color: ColorTokens.textSecondary,
          ),
        );
        stateKey = "countdown";
      } else if (isRec) {
        if (isPaused) {
          title = "PAUSED";
          titleColor = ColorTokens.warningOrange;
          subtitleWidget = Text(
            controller.formattedDuration,
            style: TextStyle(
              fontSize: TypographyTokens.fontSizeTitle, // 24pt
              fontFamily: 'monospace',
              fontWeight: TypographyTokens.fontWeightBold,
              color: ColorTokens.textPrimary,
            ),
          );
          stateKey = "paused";
        } else {
          title = "Recording...";
          titleColor = ColorTokens.errorRed;
          subtitleWidget = Text(
            controller.formattedDuration,
            style: TextStyle(
              fontSize: TypographyTokens.fontSizeTitle, // 24pt
              fontFamily: 'monospace',
              fontWeight: TypographyTokens.fontWeightBold,
              color: ColorTokens.textPrimary,
              letterSpacing: 2,
            ),
          );
          stateKey = "recording";
        }
      } else {
        // Idle
        subtitleWidget = Text(
          "Tap to start capturing",
          style: TypographyTokens.bodySmallRegular.copyWith(
            color: ColorTokens.textSecondary,
          ),
        );
        stateKey = "idle";
      }

      final bool reduceMotion = MediaQuery.of(context).disableAnimations;

      return AnimatedSwitcher(
        duration: DurationTokens.normal,
        transitionBuilder: (Widget child, Animation<double> animation) {
          if (reduceMotion) {
            return FadeTransition(opacity: animation, child: child);
          }
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.0, 0.2),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: Column(
          key: ValueKey<String>(stateKey),
          children: [
            // Title: 24-28pt bold
            Text(
              title,
              style: TextStyle(
                fontSize: 28, // Between 24-28pt as specified
                fontWeight: TypographyTokens.fontWeightBold,
                color: titleColor,
              ),
            ),
            const SizedBox(
                height: Spacing.spacing16), // 16pt between title and helper
            subtitleWidget,
          ],
        ),
      );
    });
  }

  Widget _buildPulseRecordButton(BuildContext context, double size) {
    return Obx(() {
      // Show countdown animation if counting down
      if (controller.isCountingDown.value) {
        return CountdownAnimation(onComplete: controller.startRecordingNow);
      }

      // Determine recording state
      RecordingState state;
      if (controller.isRecording.value) {
        state = controller.isPaused.value
            ? RecordingState.paused
            : RecordingState.recording;
      } else {
        state = RecordingState.idle;
      }

      return RecordingButton(
        state: state,
        elapsedTime: controller.formattedDuration,
        size: size, // Responsive size based on screen width
        onPressed: () {
          if (controller.isRecording.value) {
            controller.stopRecording();
          } else {
            controller.prepareRecording();
          }
        },
      );
    });
  }

  Widget _buildQuickToggles(BuildContext context) {
    return Padding(
      padding: Spacing.horizontal24,
      child: Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: AudioSourceTile(
                  icon: Icons.mic_none_outlined,
                  label: "Microphone",
                  isEnabled: controller.micEnabled.value,
                  onTap: () => controller.updateSetting('micEnabled',
                      !controller.micEnabled.value, controller.micEnabled),
                ),
              ),
              const SizedBox(width: Spacing.spacing16), // 16pt gap
              Expanded(
                child: AudioSourceTile(
                  icon: Icons.volume_up_outlined,
                  label: "System Audio",
                  isEnabled: controller.internalAudioEnabled.value,
                  onTap: () => controller.updateSetting(
                      'internalAudio',
                      !controller.internalAudioEnabled.value,
                      controller.internalAudioEnabled),
                ),
              ),
            ],
          )),
    );
  }

  Widget _buildRecentPreview(BuildContext context) {
    // Sample recording data - in a real app, this would come from the controller
    final sampleRecording = RecordingData(
      id: '1',
      name: 'Gameplay_Final.mp4',
      duration: const Duration(minutes: 3, seconds: 42),
      fileSizeBytes: 34 * 1024 * 1024, // 34 MB
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    );

    return Padding(
      padding: Spacing.horizontal24,
      child: RecentRecordingCard(
        recording: sampleRecording,
        onPlayTap: () {
          // TODO: Navigate to playback screen
          debugPrint('Play tapped');
        },
        onCardTap: () {
          // TODO: Navigate to recording details
          debugPrint('Card tapped');
        },
        onMenuAction: (action) {
          switch (action) {
            case 'play':
              debugPrint('Play selected');
              break;
            case 'share':
              debugPrint('Share selected');
              break;
            case 'rename':
              debugPrint('Rename selected');
              break;
            case 'details':
              debugPrint('Details selected');
              break;
            case 'delete':
              debugPrint('Delete selected');
              break;
          }
        },
      ),
    );
  }

  /// Builds the floating controls toggle button with active indicator
  Widget _buildFloatingControlsToggle() {
    return Padding(
      padding: Spacing.horizontal24,
      child: GestureDetector(
        onTap: _toggleFloatingWindow,
        child: Container(
          height: ComponentSizes.buttonHeightPrimary, // 56pt
          padding: Spacing.horizontal16,
          decoration: BoxDecoration(
            color: ColorTokens.surfaceDark,
            borderRadius: RadiusTokens.allLarge, // 12pt
            border: Border.all(
              color: _floatingWindowActive
                  ? ColorTokens.accentGreen.withOpacity(0.5)
                  : ColorTokens.borderDark,
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    // Gear icon with active indicator
                    Stack(
                      children: [
                        Icon(
                          Icons.settings_outlined,
                          size: ComponentSizes.iconSizeSmall, // 24pt
                          color: _floatingWindowActive
                              ? ColorTokens.accentGreen
                              : ColorTokens.textSecondary,
                        ),
                        // Green dot indicator when active
                        if (_floatingWindowActive)
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: ColorTokens.accentGreen,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorTokens.surfaceDark,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: Spacing.spacing16),
                    // Button text
                    Flexible(
                      child: Text(
                        _floatingWindowActive
                            ? "Disable Floating Controls"
                            : "Enable Floating Controls",
                        overflow: TextOverflow.ellipsis,
                        style: TypographyTokens.bodyMedium.copyWith(
                          color: _floatingWindowActive
                              ? ColorTokens.accentGreen
                              : ColorTokens.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: Spacing.spacing16),
              // Toggle indicator
              AnimatedContainer(
                duration: DurationTokens.fast,
                width: 44,
                height: 24,
                decoration: BoxDecoration(
                  color: _floatingWindowActive
                      ? ColorTokens.accentGreen
                      : ColorTokens.borderDark,
                  borderRadius: RadiusTokens.allFull,
                ),
                child: AnimatedAlign(
                  duration: DurationTokens.fast,
                  alignment: _floatingWindowActive
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    width: 20,
                    height: 20,
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: ColorTokens.textPrimary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Navigation items
  static const List<NavItemData> _navItems = [
    NavItemData(
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard_rounded,
      label: 'Dashboard',
    ),
    NavItemData(
      icon: Icons.video_library_outlined,
      activeIcon: Icons.video_library_rounded,
      label: 'Recordings',
    ),
    NavItemData(
      icon: Icons.handyman_outlined,
      activeIcon: Icons.handyman_rounded,
      label: 'Tools',
    ),
  ];

  Widget _buildFloatingNavBar(BuildContext context) {
    return FloatingBottomNav(
      items: _navItems,
      selectedIndex: _selectedIndex,
      onItemTapped: _onNavItemTapped,
      height: 72,
      showLabels: true,
    );
  }
}
