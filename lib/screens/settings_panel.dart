import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/design_tokens.dart';

class SettingsPanel extends StatefulWidget {
  const SettingsPanel({Key? key}) : super(key: key);

  @override
  State<SettingsPanel> createState() => _SettingsPanelState();
}

class _SettingsPanelState extends State<SettingsPanel> {
  String _resolution = "1080x2400";
  int _fps = 30;
  String _audioMode = "VOICE";
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _resolution = prefs.getString('resolution') ?? "1080x2400";
      _fps = prefs.getInt('fps') ?? 30;
      _audioMode = prefs.getString('audioMode') ?? "VOICE";
      _isLoading = false;
    });
  }

  Future<void> _saveSetting(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is String) {
      prefs.setString(key, value);
    } else if (value is int) {
      prefs.setInt(key, value);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          padding: Spacing.all16,
          decoration: BoxDecoration(
            color: ColorTokens.backgroundDark,
            borderRadius: RadiusTokens.topExtraLarge,
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Drag handle
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: EdgeInsets.only(bottom: Spacing.spacing16),
                    decoration: BoxDecoration(
                      color: ColorTokens.textSecondary.withOpacity(0.3),
                      borderRadius: RadiusTokens.allFull,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Recording Settings",
                      style: TypographyTokens.titleBold.copyWith(
                        color: ColorTokens.textPrimary,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close,
                        color: ColorTokens.textPrimary,
                        size: ComponentSizes.iconSizeSmall,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: Spacing.spacing24),

                // Resolution
                _buildSectionHeader("Resolution"),
                _buildResolutionSelector(),
                const SizedBox(height: Spacing.spacing24),

                // FPS
                _buildSectionHeader("Frame Rate"),
                _buildFpsSelector(),
                const SizedBox(height: Spacing.spacing24),

                // Audio Mode
                _buildSectionHeader("Audio Source"),
                _buildAudioModeSelector(),
                const SizedBox(height: Spacing.spacing32),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: Spacing.spacing8),
      child: Text(
        title,
        style: TypographyTokens.bodySmallMedium.copyWith(
          color: ColorTokens.textSecondary,
        ),
      ),
    );
  }

  Widget _buildResolutionSelector() {
    final resolutions = [
      {'label': '720p', 'sub': '(1280x720)', 'val': '720x1280'},
      {'label': '1080p', 'sub': '(1920x1080)', 'val': '1080x2400'},
      {'label': '1440p', 'sub': '(1440x3200)', 'val': '1440x3200'},
    ];

    return Column(
      children: resolutions.map((res) {
        bool isSelected = _resolution == res['val'];
        return GestureDetector(
          onTap: () {
            setState(() => _resolution = res['val']!);
            _saveSetting('resolution', res['val']);
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: Spacing.spacing4 + 2), // 6pt
            padding: Spacing.all16,
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? ColorTokens.accentGreen : Colors.white10,
                width: 2,
              ),
              borderRadius: RadiusTokens.allExtraLarge,
              color: isSelected
                  ? ColorTokens.accentGreen.withOpacity(0.1)
                  : Colors.white.withOpacity(0.05),
              boxShadow: isSelected
                  ? ShadowTokens.coloredGlow(color: ColorTokens.accentGreen)
                  : [],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      res['label']!,
                      style: TypographyTokens.bodyBold.copyWith(
                        color: ColorTokens.textPrimary,
                      ),
                    ),
                    Text(
                      res['sub']!,
                      style: TypographyTokens.labelRegular.copyWith(
                        color: ColorTokens.textSecondary,
                      ),
                    ),
                  ],
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle,
                    color: ColorTokens.accentGreen,
                    size: ComponentSizes.iconSizeSmall,
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFpsSelector() {
    return Row(
      children: [
        Expanded(
          child: _buildSelectableBox("30 FPS", _fps == 30, () {
            setState(() => _fps = 30);
            _saveSetting('fps', 30);
          }),
        ),
        const SizedBox(width: Spacing.spacing8),
        Expanded(
          child: _buildSelectableBox("60 FPS", _fps == 60, () {
            setState(() => _fps = 60);
            _saveSetting('fps', 60);
          }),
        ),
      ],
    );
  }

  Widget _buildAudioModeSelector() {
    final modes = [
      {'label': 'Microphone', 'val': 'VOICE', 'icon': Icons.mic},
      {'label': 'Internal Audio', 'val': 'INTERNAL', 'icon': Icons.volume_up},
      {'label': 'Internal + Mic', 'val': 'BOTH', 'icon': Icons.mic_none},
    ];

    return Column(
      children: modes.map((mode) {
        bool isSelected = _audioMode == mode['val'];
        return GestureDetector(
          onTap: () {
            setState(() => _audioMode = mode['val'] as String);
            _saveSetting('audioMode', mode['val']);
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: Spacing.spacing4 + 2), // 6pt
            padding: Spacing.all16,
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? ColorTokens.accentGreen : Colors.white10,
                width: 2,
              ),
              borderRadius: RadiusTokens.allExtraLarge,
              color: isSelected
                  ? ColorTokens.accentGreen.withOpacity(0.1)
                  : Colors.white.withOpacity(0.05),
              boxShadow: isSelected
                  ? ShadowTokens.coloredGlow(color: ColorTokens.accentGreen)
                  : [],
            ),
            child: Row(
              children: [
                Icon(
                  mode['icon'] as IconData,
                  color: isSelected
                      ? ColorTokens.textPrimary
                      : ColorTokens.textSecondary,
                  size: ComponentSizes.iconSizeSmall,
                ),
                const SizedBox(width: Spacing.spacing16),
                Expanded(
                  child: Text(
                    mode['label'] as String,
                    style: TextStyle(
                      color: isSelected
                          ? ColorTokens.textPrimary
                          : ColorTokens.textSecondary,
                      fontWeight: isSelected
                          ? TypographyTokens.fontWeightBold
                          : TypographyTokens.fontWeightRegular,
                      fontSize: TypographyTokens.fontSizeBody,
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle,
                    color: ColorTokens.accentGreen,
                    size: ComponentSizes.iconSizeSmall,
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSelectableBox(
      String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: Spacing.spacing16),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorTokens.accentGreen
              : Colors.grey.withOpacity(0.1),
          borderRadius: RadiusTokens.allExtraLarge,
          border: Border.all(
            color: isSelected ? ColorTokens.accentGreen : Colors.transparent,
          ),
          boxShadow: isSelected
              ? ShadowTokens.coloredGlow(color: ColorTokens.accentGreen)
              : [],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected
                  ? ColorTokens.textOnLight
                  : ColorTokens.textSecondary,
              fontWeight: TypographyTokens.fontWeightBold,
              fontSize: TypographyTokens.fontSizeBodySmall,
            ),
          ),
        ),
      ),
    );
  }
}
