import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../core/app_theme.dart';
import '../controllers/recording_controller.dart';

class ToolsScreen extends StatefulWidget {
  const ToolsScreen({Key? key}) : super(key: key);

  @override
  State<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> {
  late final RecordingController controller;

  @override
  void initState() {
    super.initState();
    // Ensure controller is registered before finding.
    // If called from PageView, DashboardScreen should have already registered it.
    controller = Get.find<RecordingController>();
  }

  @override
  Widget build(BuildContext context) {
    // Ensuring background matches the dark theme
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                    16, 8, 16, 100), // Bottom padding for nav bar
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- VIDEO QUALITY SECTION ---
                    _buildSectionHeader("Video Quality"),
                    Obx(() => _buildSettingsCard([
                          _buildSettingsItem(
                            icon: Icons.hd,
                            iconColor: Colors.blue,
                            title: "Resolution",
                            value: controller.resolution.value,
                            onTap: () => _showSelectionSheet(
                                "Resolution",
                                ["1080p", "720p", "480p"],
                                controller.resolution),
                          ),
                          _buildDivider(),
                          _buildSettingsItem(
                            icon: Icons.speed,
                            iconColor: Colors.purple,
                            title: "Frame Rate",
                            value: controller.frameRate.value,
                            valueColor: AppColors.primary,
                            onTap: () => _showSelectionSheet(
                                "Frame Rate",
                                ["60 FPS", "30 FPS", "24 FPS"],
                                controller.frameRate),
                          ),
                          _buildDivider(),
                          _buildSettingsItem(
                            icon: Icons.equalizer,
                            iconColor: Colors.orange,
                            title: "Bitrate",
                            value: controller.bitrate.value,
                            onTap: () => _showSelectionSheet(
                                "Bitrate",
                                ["Auto", "12 Mbps", "8 Mbps", "6 Mbps"],
                                controller.bitrate),
                          ),
                          _buildDivider(),
                          _buildSettingsItem(
                            icon: Icons.screen_rotation,
                            iconColor: Colors.grey,
                            title: "Orientation",
                            value: controller.orientation.value,
                            onTap: () => _showSelectionSheet(
                                "Orientation",
                                ["Auto", "Portrait", "Landscape"],
                                controller.orientation),
                          ),
                        ])),

                    const SizedBox(height: 24),

                    // --- AUDIO SECTION ---
                    _buildSectionHeader("Audio"),
                    Obx(() => _buildSettingsCard([
                          _buildSwitchItem(
                            icon: Icons.music_note,
                            iconColor: Colors.pink,
                            title: "Internal Audio",
                            subtitle: "Record system sounds",
                            value: controller.internalAudioEnabled.value,
                            onChanged: (v) => controller.updateSetting(
                                'internalAudio',
                                v,
                                controller.internalAudioEnabled),
                          ),
                          _buildDivider(),
                          _buildSwitchItem(
                            icon: Icons.mic,
                            iconColor: Colors.red,
                            title: "Microphone",
                            subtitle: "Record voice commentary",
                            value: controller.micEnabled.value,
                            onChanged: (v) => controller.updateSetting(
                                'micEnabled', v, controller.micEnabled),
                          ),
                          _buildDivider(),
                          _buildSliderItem(
                            label: "Mic Volume",
                            value: controller.micVolume.value,
                            onChanged: (v) => controller.updateSetting(
                                'micVolume', v, controller.micVolume),
                          ),
                        ])),

                    const SizedBox(height: 24),

                    // --- TOOLS & OVERLAY SECTION ---
                    _buildSectionHeader("Tools & Overlay"),
                    Obx(() => _buildSettingsCard([
                          _buildSwitchItem(
                            icon: Icons.layers,
                            iconColor: Colors.cyan,
                            title: "Floating Control",
                            subtitle: "Show tools on screen",
                            value: controller.isOverlayEnabled.value,
                            onChanged: (v) {
                              controller.isOverlayEnabled.value = v;
                              if (v) {
                                controller.showOverlay();
                              } else {
                                controller.closeOverlay();
                              }
                            },
                          ),
                          _buildDivider(),
                          _buildSwitchItem(
                            icon: Icons.touch_app,
                            iconColor: Colors.teal,
                            title: "Show Touches",
                            value: controller.showTouchesEnabled.value,
                            onChanged: (v) => controller.updateSetting(
                                'showTouches',
                                v,
                                controller.showTouchesEnabled),
                          ),
                          _buildDivider(),
                          _buildSwitchItem(
                            icon: Icons.videocam,
                            iconColor: Colors.indigo,
                            title: "Camera Face Cam",
                            value: controller.cameraFaceCamEnabled.value,
                            onChanged: (v) => controller.updateSetting(
                                'cameraFaceCam',
                                v,
                                controller.cameraFaceCamEnabled),
                          ),
                          _buildDivider(),
                          _buildSettingsItem(
                            icon: Icons.timer,
                            iconColor: Colors.yellow[700]!,
                            title: "Countdown",
                            value: controller.countdown.value,
                            onTap: () => _showSelectionSheet(
                                "Countdown",
                                ["None", "3s", "5s", "10s"],
                                controller.countdown),
                          ),
                        ])),

                    const SizedBox(height: 24),

                    // --- STORAGE & INFO SECTION ---
                    _buildSectionHeader("Storage & App Info"),
                    _buildSettingsCard([
                      _buildSettingsItem(
                        icon: Icons.folder,
                        iconColor: Colors.grey,
                        title: "Storage Location",
                        value: "Internal / Movies",
                      ),
                      _buildDivider(),
                      _buildSettingsItem(
                        icon: Icons.info_outline,
                        iconColor: Colors.green,
                        title: "Version",
                        value: "v1.0.2",
                        hideChevron: true,
                      ),
                    ]),

                    const SizedBox(height: 32),

                    // --- START RECORDING BUTTON ---
                    _buildStartRecordingButton(),

                    const SizedBox(height: 16),
                    Center(
                      child: Text(
                        "Settings are automatically saved.",
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.backgroundDark.withOpacity(0.8),
        border:
            Border(bottom: BorderSide(color: Colors.white.withOpacity(0.05))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Button (Functional)
          InkWell(
            onTap: () {
              // In dashboard context, this might just go back to home tab or pop if pushed
              // But usually in a TabView, it might not do anything unless handled by parent
            },
            borderRadius: BorderRadius.circular(50),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(50)),
              alignment: Alignment.center,
              child:
                  const Icon(Icons.chevron_left, color: Colors.white, size: 28),
            ),
          ),

          const Text(
            "Tools & Settings",
            style: TextStyle(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),

          // Spacer to balance the back button
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(AppDimens.radius),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
        boxShadow: AppTheme.coloredShadow(color: Colors.black, opacity: 0.2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _buildDivider() {
    return Divider(
        height: 1,
        thickness: 1,
        color: Colors.white.withOpacity(0.05),
        indent: 56);
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
    Color? valueColor,
    bool hideChevron = false,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            // Icon Circle
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),

            // Title
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500),
              ),
            ),

            // Value
            Text(
              value,
              style: TextStyle(
                color: valueColor ?? AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),

            // Chevron
            if (!hideChevron) ...[
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, color: Colors.grey[600], size: 20),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Icon Circle
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),

          // Texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style:
                        TextStyle(color: AppColors.textSecondary, fontSize: 12),
                  ),
                ],
              ],
            ),
          ),

          // Toggle Switch
          // Using CupertinoSwitch for the smoother iOS-like toggle feel shown in design
          Transform.scale(
            scale: 0.8,
            child: CupertinoSwitch(
              value: value,
              activeColor: AppColors.primary,
              trackColor: Colors.grey[700],
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderItem({
    required String label,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding:
                    const EdgeInsets.only(left: 44.0), // Align with text above
                child: Text(label,
                    style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500)),
              ),
              Text("${value.toInt()}%",
                  style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 14,
                      fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 32.0),
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: AppColors.primary,
                inactiveTrackColor: Colors.grey[700],
                thumbColor: Colors.white,
                trackHeight: 4.0,
                thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 10.0),
                overlayShape:
                    const RoundSliderOverlayShape(overlayRadius: 20.0),
                overlayColor: AppColors.primary.withOpacity(0.2),
              ),
              child: Slider(
                value: value,
                min: 0,
                max: 100,
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStartRecordingButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(30), // Full pill shape
        boxShadow: AppTheme.coloredShadow(
            color: AppColors.primary, blurRadius: 20, spreadRadius: 0),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            controller.prepareRecording();
          },
          borderRadius: BorderRadius.circular(30),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.videocam, color: Colors.black, size: 24),
              SizedBox(width: 8),
              Text(
                "Start Recording",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSelectionSheet(
      String title, List<String> options, RxString observable) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardSurface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              ...options
                  .map((option) => ListTile(
                        title: Text(option,
                            style: TextStyle(
                                color: option == observable.value
                                    ? AppColors.primary
                                    : Colors.white)),
                        trailing: option == observable.value
                            ? Icon(Icons.check, color: AppColors.primary)
                            : null,
                        onTap: () {
                          // Slight hack to map complex keys if needed, but for now simple string match
                          String key = title.toLowerCase().replaceAll(" ", "");
                          if (title == "Frame Rate")
                            key = "frameRate"; // fix naming
                          controller.updateSetting(key, option, observable);
                          Navigator.pop(context);
                        },
                      ))
                  .toList()
            ],
          ),
        );
      },
    );
  }
}
