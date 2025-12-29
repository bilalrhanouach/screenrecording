import 'package:flutter/material.dart';
import '../core/design_tokens.dart';

/// Audio source tile states for validation and visual feedback
enum AudioTileState {
  /// Source is enabled and working
  enabled,

  /// Source is disabled (user toggled off)
  disabled,

  /// Permission required (e.g., microphone not granted)
  permissionRequired,

  /// Error state (e.g., system audio failed)
  error,
}

/// A reusable toggleable tile for audio source options (Microphone, System Audio).
///
/// Features:
/// - Clear ON/OFF visual states with color transitions
/// - Animated state changes (200-300ms)
/// - Minimum 48pt tap target
/// - Status indicator on the right (green dot for ON, gray for OFF)
/// - Permission denied state with lock icon
/// - Error state with warning badge
/// - Toggle confirmation animation (border pulse)
class AudioSourceTile extends StatefulWidget {
  /// Icon to display on the left side
  final IconData icon;

  /// Label text for the audio source
  final String label;

  /// Whether the tile is enabled/active
  final bool isEnabled;

  /// Callback when the tile is tapped
  final VoidCallback onTap;

  /// Optional subtitle text (e.g., "Internal" or "External")
  final String? subtitle;

  /// Current state of the tile (for validation feedback)
  final AudioTileState state;

  /// Error message to display (when state is error)
  final String? errorMessage;

  /// Callback when permission is requested
  final VoidCallback? onRequestPermission;

  const AudioSourceTile({
    Key? key,
    required this.icon,
    required this.label,
    required this.isEnabled,
    required this.onTap,
    this.subtitle,
    this.state = AudioTileState.disabled,
    this.errorMessage,
    this.onRequestPermission,
  }) : super(key: key);

  @override
  State<AudioSourceTile> createState() => _AudioSourceTileState();
}

class _AudioSourceTileState extends State<AudioSourceTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _pulseAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.5)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.5, end: 1.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 50,
      ),
    ]).animate(_pulseController);
  }

  @override
  void didUpdateWidget(AudioSourceTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isEnabled != widget.isEnabled) {
      _pulseController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  AudioTileState get _effectiveState {
    if (widget.state == AudioTileState.permissionRequired ||
        widget.state == AudioTileState.error) {
      return widget.state;
    }
    return widget.isEnabled ? AudioTileState.enabled : AudioTileState.disabled;
  }

  @override
  Widget build(BuildContext context) {
    final effectiveState = _effectiveState;
    final Color borderColor = _getBorderColor(effectiveState);
    final Color iconColor = _getIconColor(effectiveState);
    final Color labelColor = _getLabelColor(effectiveState);
    final Color subtitleColor = _getSubtitleColor(effectiveState);
    final Color indicatorColor = _getIndicatorColor(effectiveState);

    return GestureDetector(
      onTap: () {
        if (effectiveState == AudioTileState.permissionRequired) {
          widget.onRequestPermission?.call();
        } else {
          widget.onTap();
        }
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) {
          return TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: widget.isEnabled ? 1.0 : 0.0),
            duration: DurationTokens.normal,
            curve: CurveTokens.standard,
            builder: (context, value, child) {
              return AnimatedContainer(
                duration: DurationTokens.normal,
                curve: CurveTokens.standard,
                constraints: const BoxConstraints(
                  minHeight: ComponentSizes.formFieldHeight,
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: Spacing.spacing16,
                  vertical: Spacing.spacing8 + Spacing.spacing4,
                ),
                decoration: BoxDecoration(
                  color: ColorTokens.surfaceDark,
                  borderRadius: RadiusTokens.allExtraLarge,
                  border: Border.all(
                    color: borderColor,
                    width: 1.5 * _pulseAnimation.value,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      offset: const Offset(0, 4),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _buildIcon(iconColor, effectiveState),
                          const SizedBox(
                              width: Spacing.spacing8 + Spacing.spacing4),
                          Expanded(
                            child: _buildLabels(
                                labelColor, subtitleColor, effectiveState),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: Spacing.spacing8),
                    _buildStatusIndicator(
                        indicatorColor, value, effectiveState),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildIcon(Color color, AudioTileState state) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(
          state == AudioTileState.permissionRequired
              ? Icons.lock_outline
              : widget.icon,
          size: ComponentSizes.iconSizeSmall,
          color: color,
        ),
        if (state == AudioTileState.error)
          Positioned(
            top: -2,
            right: -2,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorTokens.errorRed,
                border: Border.all(color: ColorTokens.surfaceDark, width: 1),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLabels(
      Color labelColor, Color subtitleColor, AudioTileState state) {
    String displaySubtitle = widget.subtitle ?? '';
    if (state == AudioTileState.permissionRequired) {
      displaySubtitle = 'Permission required';
    } else if (state == AudioTileState.error) {
      displaySubtitle = widget.errorMessage ?? 'Error occurred';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.label,
          style: TypographyTokens.bodySmallMedium.copyWith(color: labelColor),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (displaySubtitle.isNotEmpty) ...[
          const SizedBox(height: Spacing.spacing4),
          Text(
            displaySubtitle,
            style: TypographyTokens.labelRegular.copyWith(
              color: state == AudioTileState.error
                  ? ColorTokens.errorRed.withOpacity(0.8)
                  : state == AudioTileState.permissionRequired
                      ? ColorTokens.warningOrange.withOpacity(0.8)
                      : subtitleColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  Widget _buildStatusIndicator(
      Color color, double animationValue, AudioTileState state) {
    if (state == AudioTileState.permissionRequired) {
      return Icon(Icons.arrow_forward_ios,
          size: 14, color: ColorTokens.warningOrange);
    }
    if (state == AudioTileState.error) {
      return Icon(Icons.warning_amber_rounded,
          size: 18, color: ColorTokens.errorRed);
    }

    return AnimatedContainer(
      duration: DurationTokens.normal,
      width: Spacing.spacing8 + Spacing.spacing4,
      height: Spacing.spacing8 + Spacing.spacing4,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: widget.isEnabled
            ? [
                BoxShadow(
                  color:
                      ColorTokens.accentGreen.withOpacity(0.5 * animationValue),
                  blurRadius: Spacing.spacing8,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: widget.isEnabled
          ? Center(
              child: AnimatedOpacity(
                duration: DurationTokens.fast,
                opacity: animationValue,
                child: Icon(Icons.check,
                    size: 8, color: ColorTokens.backgroundDark),
              ),
            )
          : null,
    );
  }

  Color _getBorderColor(AudioTileState state) {
    switch (state) {
      case AudioTileState.enabled:
        return ColorTokens.accentGreen.withOpacity(0.4);
      case AudioTileState.disabled:
        return ColorTokens.borderDark.withOpacity(0.3);
      case AudioTileState.permissionRequired:
        return ColorTokens.warningOrange.withOpacity(0.3);
      case AudioTileState.error:
        return ColorTokens.errorRed.withOpacity(0.3);
    }
  }

  Color _getIconColor(AudioTileState state) {
    switch (state) {
      case AudioTileState.enabled:
        return ColorTokens.accentGreen;
      case AudioTileState.disabled:
        return ColorTokens.textSecondary.withOpacity(0.6);
      case AudioTileState.permissionRequired:
        return ColorTokens.warningOrange.withOpacity(0.7);
      case AudioTileState.error:
        return ColorTokens.textSecondary.withOpacity(0.6);
    }
  }

  Color _getLabelColor(AudioTileState state) {
    switch (state) {
      case AudioTileState.enabled:
        return ColorTokens.textPrimary;
      case AudioTileState.disabled:
      case AudioTileState.permissionRequired:
      case AudioTileState.error:
        return ColorTokens.textSecondary.withOpacity(0.7);
    }
  }

  Color _getSubtitleColor(AudioTileState state) {
    switch (state) {
      case AudioTileState.enabled:
        return ColorTokens.textSecondary;
      case AudioTileState.disabled:
        return ColorTokens.textTertiary.withOpacity(0.5);
      case AudioTileState.permissionRequired:
        return ColorTokens.warningOrange.withOpacity(0.8);
      case AudioTileState.error:
        return ColorTokens.errorRed.withOpacity(0.8);
    }
  }

  Color _getIndicatorColor(AudioTileState state) {
    switch (state) {
      case AudioTileState.enabled:
        return ColorTokens.accentGreen;
      case AudioTileState.disabled:
        return ColorTokens.textTertiary;
      case AudioTileState.permissionRequired:
        return ColorTokens.warningOrange;
      case AudioTileState.error:
        return ColorTokens.errorRed;
    }
  }
}

/// A variant of AudioSourceTile with a toggle switch instead of a status dot.
class AudioSourceTileWithSwitch extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isEnabled;
  final ValueChanged<bool> onToggle;
  final String? subtitle;

  const AudioSourceTileWithSwitch({
    Key? key,
    required this.icon,
    required this.label,
    required this.isEnabled,
    required this.onToggle,
    this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color borderColor = isEnabled
        ? ColorTokens.accentGreen.withOpacity(0.4)
        : ColorTokens.borderDark.withOpacity(0.3);
    final Color iconColor = isEnabled
        ? ColorTokens.accentGreen
        : ColorTokens.textSecondary.withOpacity(0.6);
    final Color labelColor = isEnabled
        ? ColorTokens.textPrimary
        : ColorTokens.textSecondary.withOpacity(0.7);

    return GestureDetector(
      onTap: () => onToggle(!isEnabled),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: DurationTokens.normal,
        constraints:
            const BoxConstraints(minHeight: ComponentSizes.formFieldHeight),
        padding: EdgeInsets.symmetric(
          horizontal: Spacing.spacing16,
          vertical: Spacing.spacing8 + Spacing.spacing4,
        ),
        decoration: BoxDecoration(
          color: ColorTokens.surfaceDark,
          borderRadius: RadiusTokens.allExtraLarge,
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon,
                    size: ComponentSizes.iconSizeSmall, color: iconColor),
                const SizedBox(width: Spacing.spacing8 + Spacing.spacing4),
                Text(label,
                    style: TypographyTokens.bodySmallMedium
                        .copyWith(color: labelColor)),
              ],
            ),
            _buildToggleSwitch(),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleSwitch() {
    return AnimatedContainer(
      duration: DurationTokens.normal,
      width: 40,
      height: 24,
      decoration: BoxDecoration(
        borderRadius: RadiusTokens.allFull,
        color: isEnabled
            ? ColorTokens.accentGreen
            : ColorTokens.textTertiary.withOpacity(0.3),
      ),
      padding: EdgeInsets.all(2),
      child: AnimatedAlign(
        duration: DurationTokens.fast,
        alignment: isEnabled ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ColorTokens.textPrimary,
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 2)),
            ],
          ),
        ),
      ),
    );
  }
}
