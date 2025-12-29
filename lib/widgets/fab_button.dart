import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../core/design_tokens.dart';

/// FAB size variants following the hierarchy:
/// - Hero: 120px - Primary action (Record button)
/// - Large: 72px - Prominent secondary actions (Microphone)
/// - Regular: 64px - Standard secondary actions
/// - Small: 48px - Tertiary actions
enum FABSize {
  /// Hero size: 120px diameter - Primary/main action
  hero,

  /// Large size: 72px diameter - Prominent secondary
  large,

  /// Regular size: 64px diameter - Standard secondary
  regular,

  /// Small size: 48px diameter - Tertiary
  small,
}

/// FAB visual style variants
enum FABVariant {
  /// Solid filled background color
  filled,

  /// White/transparent background with colored border
  outlined,

  /// Gradient background
  gradient,
}

/// A polished Floating Action Button with configurable size, variant, and styling.
///
/// Follows the FAB hierarchy:
/// - Main FAB (hero) ≥ secondary FABs by at least 1.5x
/// - All FABs are perfect circles with consistent internal padding
/// - Includes hover/pressed/disabled states with shadow animations
///
/// Example usage:
/// ```dart
/// FABButton(
///   size: FABSize.hero,
///   variant: FABVariant.gradient,
///   gradient: LinearGradient(colors: [ColorTokens.fabBlue, ColorTokens.fabCyan]),
///   label: 'Record',
///   onPressed: () => startRecording(),
///   semanticLabel: 'Start recording',
/// )
/// ```
class FABButton extends StatefulWidget {
  /// The size of the FAB (hero, large, regular, small)
  final FABSize size;

  /// The visual variant (filled, outlined, gradient)
  final FABVariant variant;

  /// Color category for automatic color theming (uses FABColors)
  /// If set, this overrides backgroundColor/gradient with theme-aware colors
  final FABColorCategory? colorCategory;

  /// Background color for filled variant (overridden by colorCategory)
  final Color? backgroundColor;

  /// Gradient for gradient variant (overridden by colorCategory)
  final Gradient? gradient;

  /// Border color for outlined variant
  final Color? borderColor;

  /// Border width for outlined variant (default: 2.0)
  final double borderWidth;

  /// Icon widget to display in the FAB center
  final Widget? icon;

  /// Optional label text (primarily for hero FAB)
  final String? label;

  /// Label text style override
  final TextStyle? labelStyle;

  /// Callback when button is pressed
  final VoidCallback? onPressed;

  /// Semantic label for accessibility
  final String semanticLabel;

  /// Whether the button is enabled
  final bool isEnabled;

  /// Custom shadow override
  final List<BoxShadow>? customShadow;

  /// Whether to provide haptic feedback on press
  final bool enableHapticFeedback;

  /// Whether to show ripple effect on press
  final bool enableRipple;

  const FABButton({
    super.key,
    this.size = FABSize.regular,
    this.variant = FABVariant.filled,
    this.colorCategory,
    this.backgroundColor,
    this.gradient,
    this.borderColor,
    this.borderWidth = 2.0,
    this.icon,
    this.label,
    this.labelStyle,
    this.onPressed,
    required this.semanticLabel,
    this.isEnabled = true,
    this.customShadow,
    this.enableHapticFeedback = true,
    this.enableRipple = true,
  });

  @override
  State<FABButton> createState() => _FABButtonState();
}

class _FABButtonState extends State<FABButton> {
  bool _isPressed = false;
  bool _isHovered = false;
  bool _isFocused = false;
  late FocusNode _focusNode;

  /// Transition durations per specification
  static const Duration _hoverTransition = Duration(milliseconds: 300);
  static const Duration _pressedTransition = Duration(milliseconds: 100);

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    setState(() => _isFocused = _focusNode.hasFocus);
  }

  /// Handle keyboard activation (Enter/Space)
  void _handleKeyEvent(KeyEvent event) {
    if (!widget.isEnabled) return;
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.enter ||
          event.logicalKey == LogicalKeyboardKey.space) {
        _handleTapDown(TapDownDetails());
      }
    } else if (event is KeyUpEvent) {
      if (event.logicalKey == LogicalKeyboardKey.enter ||
          event.logicalKey == LogicalKeyboardKey.space) {
        _handleTapUp(TapUpDetails(
          globalPosition: Offset.zero,
          kind: PointerDeviceKind.unknown,
        ));
      }
    }
  }

  /// Check if this is a primary (hero) FAB
  bool get _isPrimary => widget.size == FABSize.hero;

  /// Get hover scale based on FAB type
  double get _hoverScale => _isPrimary
      ? ShadowTokens.fabPrimaryHoverScale
      : ShadowTokens.fabSecondaryHoverScale;

  /// Get pressed scale based on FAB type
  double get _pressedScale => _isPrimary
      ? ShadowTokens.fabPrimaryPressedScale
      : ShadowTokens.fabSecondaryPressedScale;

  /// Get hover Y translation based on FAB type
  double get _hoverTranslateY => _isPrimary
      ? ShadowTokens.fabPrimaryHoverTranslateY
      : ShadowTokens.fabSecondaryHoverTranslateY;

  /// Get pressed Y translation based on FAB type
  double get _pressedTranslateY => _isPrimary
      ? ShadowTokens.fabPrimaryPressedTranslateY
      : ShadowTokens.fabSecondaryPressedTranslateY;

  /// Get the diameter based on FAB size
  double get _diameter {
    switch (widget.size) {
      case FABSize.hero:
        return ComponentSizes.fabHero;
      case FABSize.large:
        return ComponentSizes.fabLarge;
      case FABSize.regular:
        return ComponentSizes.fabRegular;
      case FABSize.small:
        return ComponentSizes.fabSmall;
    }
  }

  /// Get the icon size based on FAB size (using specific tokens)
  double get _iconSize {
    switch (widget.size) {
      case FABSize.hero:
        return ComponentSizes.fabIconHero;
      case FABSize.large:
        return ComponentSizes.fabIconLarge;
      case FABSize.regular:
        return ComponentSizes.fabIconRegular;
      case FABSize.small:
        return ComponentSizes.fabIconSmall;
    }
  }

  /// Get the REST state shadow based on FAB size
  List<BoxShadow> get _restShadow {
    if (widget.customShadow != null) return widget.customShadow!;

    switch (widget.size) {
      case FABSize.hero:
        return ShadowTokens.fabPrimaryRest;
      case FABSize.large:
      case FABSize.regular:
        return ShadowTokens.fabSecondaryRest;
      case FABSize.small:
        return ShadowTokens.fabSmallRest;
    }
  }

  /// Get the HOVER state shadow based on FAB size
  List<BoxShadow> get _hoverShadow {
    switch (widget.size) {
      case FABSize.hero:
        return ShadowTokens.fabPrimaryHover;
      case FABSize.large:
      case FABSize.regular:
        return ShadowTokens.fabSecondaryHover;
      case FABSize.small:
        return ShadowTokens.fabSmallHover;
    }
  }

  /// Get the PRESSED state shadow based on FAB size
  List<BoxShadow> get _pressedShadow {
    switch (widget.size) {
      case FABSize.hero:
        return ShadowTokens.fabPrimaryPressed;
      case FABSize.large:
      case FABSize.regular:
        return ShadowTokens.fabSecondaryPressed;
      case FABSize.small:
        return ShadowTokens.fabSmallPressed;
    }
  }

  /// Get the current shadow based on interaction state
  List<BoxShadow> get _currentShadow {
    if (!widget.isEnabled) {
      return _restShadow
          .map((s) => BoxShadow(
                color: s.color.withOpacity(s.color.opacity * 0.3),
                offset: s.offset,
                blurRadius: s.blurRadius,
                spreadRadius: s.spreadRadius,
              ))
          .toList();
    }

    if (_isPressed) {
      return _pressedShadow;
    }

    if (_isHovered) {
      return _hoverShadow;
    }

    return _restShadow;
  }

  /// Get current transition duration based on state change
  Duration get _currentTransitionDuration {
    if (_isPressed) {
      return _pressedTransition; // 100ms ease-in for pressed
    }
    return _hoverTransition; // 300ms ease-out for hover/rest
  }

  /// Get current scale value
  double get _currentScale {
    if (!widget.isEnabled) return 1.0;
    if (_isPressed) return _pressedScale;
    if (_isHovered) return _hoverScale;
    return 1.0;
  }

  /// Get current Y translation value
  double get _currentTranslateY {
    if (!widget.isEnabled) return 0.0;
    if (_isPressed) return _pressedTranslateY;
    if (_isHovered) return _hoverTranslateY;
    return 0.0;
  }

  /// Get background decoration based on variant
  BoxDecoration get _backgroundDecoration {
    final bool isOutlined = widget.variant == FABVariant.outlined;
    final bool isGradient = widget.variant == FABVariant.gradient;

    Color bgColor = widget.backgroundColor ?? ColorTokens.fabBlue;
    if (isOutlined) {
      bgColor = Colors.white;
    }

    return BoxDecoration(
      color: isGradient ? null : bgColor,
      gradient: isGradient ? widget.gradient : null,
      shape: BoxShape.circle,
      border: isOutlined
          ? Border.all(
              color: widget.borderColor ?? ColorTokens.fabOrange,
              width: widget.borderWidth,
            )
          : null,
      boxShadow: _currentShadow,
    );
  }

  void _handleTapDown(TapDownDetails details) {
    if (!widget.isEnabled) return;
    setState(() => _isPressed = true);
    if (widget.enableHapticFeedback) {
      HapticFeedback.lightImpact();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    if (!widget.isEnabled) return;
    setState(() => _isPressed = false);
    widget.onPressed?.call();
  }

  void _handleTapCancel() {
    if (!widget.isEnabled) return;
    setState(() => _isPressed = false);
  }

  void _handleHoverChange(bool isHovered) {
    if (!widget.isEnabled) return;
    setState(() => _isHovered = isHovered);
  }

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = MediaQuery.of(context).disableAnimations;
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // Focus ring size (diameter + offset + ring width)
    final double focusRingSize = _diameter +
        (FABAccessibilityConfig.focusRingOffset * 2) +
        (FABAccessibilityConfig.focusRingWidth * 2);

    return Semantics(
      button: true,
      enabled: widget.isEnabled,
      label: widget.semanticLabel,
      child: Focus(
        focusNode: _focusNode,
        onKeyEvent: (node, event) {
          _handleKeyEvent(event);
          return KeyEventResult.handled;
        },
        child: MouseRegion(
          onEnter: (_) => _handleHoverChange(true),
          onExit: (_) => _handleHoverChange(false),
          cursor: widget.isEnabled
              ? SystemMouseCursors.click
              : SystemMouseCursors.forbidden,
          child: GestureDetector(
            onTapDown: _handleTapDown,
            onTapUp: _handleTapUp,
            onTapCancel: _handleTapCancel,
            child: SizedBox(
              width: focusRingSize,
              height: focusRingSize,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Focus ring (visible only when focused via keyboard)
                  if (_isFocused)
                    AnimatedContainer(
                      duration: DurationTokens.fast,
                      width: _diameter +
                          (FABAccessibilityConfig.focusRingOffset * 2),
                      height: _diameter +
                          (FABAccessibilityConfig.focusRingOffset * 2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDarkMode
                              ? FABAccessibilityConfig.focusRingColorDark
                              : FABAccessibilityConfig.focusRingColor,
                          width: FABAccessibilityConfig.focusRingWidth,
                        ),
                      ),
                    ),
                  // Main FAB button
                  AnimatedContainer(
                    duration: reduceMotion
                        ? Duration.zero
                        : _currentTransitionDuration,
                    curve: _isPressed ? Curves.easeIn : Curves.easeOut,
                    transform: Matrix4.identity()
                      ..translate(0.0, reduceMotion ? 0.0 : _currentTranslateY)
                      ..scale(reduceMotion ? 1.0 : _currentScale),
                    transformAlignment: Alignment.center,
                    child: AnimatedOpacity(
                      duration: reduceMotion
                          ? Duration.zero
                          : FABAnimationConfig.disableDuration,
                      opacity: widget.isEnabled
                          ? FABAnimationConfig.normalOpacity
                          : FABAnimationConfig.disabledOpacity,
                      child: AnimatedContainer(
                        duration: reduceMotion
                            ? Duration.zero
                            : _currentTransitionDuration,
                        curve: _isPressed ? Curves.easeIn : Curves.easeOut,
                        width: _diameter,
                        height: _diameter,
                        decoration: _backgroundDecoration,
                        child: Center(
                          child: _buildContent(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    // If we have a label (hero FAB), show text
    if (widget.label != null) {
      return _buildLabelContent();
    }

    // Otherwise, show icon
    if (widget.icon != null) {
      return SizedBox(
        width: _iconSize,
        height: _iconSize,
        child: FittedBox(
          fit: BoxFit.contain,
          child: widget.icon,
        ),
      );
    }

    // Default fallback
    return const SizedBox.shrink();
  }

  Widget _buildLabelContent() {
    final TextStyle defaultStyle = TextStyle(
      color: Colors.white,
      fontSize: _getLabelFontSize(),
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
      shadows: [
        Shadow(
          color: Colors.black.withOpacity(0.15),
          offset: const Offset(0, 4),
          blurRadius: 8,
        ),
      ],
    );

    return Padding(
      padding: EdgeInsets.all(ComponentSizes.fabPadding * 2),
      child: Text(
        widget.label!,
        style: widget.labelStyle ?? defaultStyle,
        textAlign: TextAlign.center,
      ),
    );
  }

  double _getLabelFontSize() {
    switch (widget.size) {
      case FABSize.hero:
        return 24.0;
      case FABSize.large:
        return 18.0;
      case FABSize.regular:
        return 14.0;
      case FABSize.small:
        return 12.0;
    }
  }
}

// =============================================================================
// FAB ICON HELPER
// =============================================================================

/// Standard FAB icon asset paths
abstract class FABIconAssets {
  static const String mic = 'assets/mic_icon.svg';
  static const String pause = 'assets/pause_icon.svg';
  static const String stop = 'assets/stop_icon.svg';
  static const String settings = 'assets/settings_icon.svg';
  static const String plus = 'assets/plus_icon.svg';
  static const String record = 'assets/record_icon.svg';
}

/// Helper widget for creating properly sized SVG icons for FABs
///
/// Uses consistent stroke width and sizing based on FAB size.
/// All icons use 64x64 viewBox for consistency.
class FABIcon extends StatelessWidget {
  /// Path to the SVG asset
  final String assetPath;

  /// Icon color (applied via colorFilter)
  final Color color;

  /// Size of the icon (use ComponentSizes.fabIcon* tokens)
  final double size;

  const FABIcon({
    super.key,
    required this.assetPath,
    this.color = Colors.white,
    this.size = 28.0,
  });

  /// Create a FAB icon with size based on FAB size enum
  factory FABIcon.forSize({
    Key? key,
    required String assetPath,
    required FABSize fabSize,
    Color color = Colors.white,
  }) {
    double iconSize;
    switch (fabSize) {
      case FABSize.hero:
        iconSize = ComponentSizes.fabIconHero;
        break;
      case FABSize.large:
        iconSize = ComponentSizes.fabIconLarge;
        break;
      case FABSize.regular:
        iconSize = ComponentSizes.fabIconRegular;
        break;
      case FABSize.small:
        iconSize = ComponentSizes.fabIconSmall;
        break;
    }
    return FABIcon(
      key: key,
      assetPath: assetPath,
      color: color,
      size: iconSize,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}

// =============================================================================
// PRE-BUILT FAB VARIANTS
// =============================================================================

/// Stop/Delete FAB - Red filled with stop icon
class StopFAB extends StatelessWidget {
  final VoidCallback? onPressed;
  final FABSize size;
  final bool isEnabled;

  const StopFAB({
    super.key,
    this.onPressed,
    this.size = FABSize.large,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return FABButton(
      size: size,
      variant: FABVariant.filled,
      backgroundColor: ColorTokens.fabRed,
      icon: const Icon(Icons.stop_rounded, color: Colors.white),
      onPressed: onPressed,
      isEnabled: isEnabled,
      semanticLabel: 'Stop recording',
    );
  }
}

/// Pause FAB - Red filled with pause icon
class PauseFAB extends StatelessWidget {
  final VoidCallback? onPressed;
  final FABSize size;
  final bool isEnabled;

  const PauseFAB({
    super.key,
    this.onPressed,
    this.size = FABSize.regular,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return FABButton(
      size: size,
      variant: FABVariant.filled,
      backgroundColor: ColorTokens.fabRed,
      icon: const Icon(Icons.pause_rounded, color: Colors.white),
      onPressed: onPressed,
      isEnabled: isEnabled,
      semanticLabel: 'Pause recording',
    );
  }
}

/// Add/Plus FAB - Green filled with plus icon
class AddFAB extends StatelessWidget {
  final VoidCallback? onPressed;
  final FABSize size;
  final bool isEnabled;

  const AddFAB({
    super.key,
    this.onPressed,
    this.size = FABSize.regular,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return FABButton(
      size: size,
      variant: FABVariant.filled,
      backgroundColor: ColorTokens.fabGreen,
      icon: const Icon(Icons.add_rounded, color: Colors.white),
      onPressed: onPressed,
      isEnabled: isEnabled,
      semanticLabel: 'Add new item',
    );
  }
}

/// Settings FAB - White outlined with orange gear icon
class SettingsFAB extends StatelessWidget {
  final VoidCallback? onPressed;
  final FABSize size;
  final bool isEnabled;

  const SettingsFAB({
    super.key,
    this.onPressed,
    this.size = FABSize.small,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return FABButton(
      size: size,
      variant: FABVariant.outlined,
      borderColor: ColorTokens.fabOrange,
      borderWidth: 1.8,
      icon: Icon(Icons.settings, color: ColorTokens.fabOrange),
      onPressed: onPressed,
      isEnabled: isEnabled,
      semanticLabel: 'Open settings',
    );
  }
}

/// Main Record FAB - Gradient hero with "record" label
class RecordFAB extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isEnabled;
  final String label;

  const RecordFAB({
    super.key,
    this.onPressed,
    this.isEnabled = true,
    this.label = 'record',
  });

  @override
  Widget build(BuildContext context) {
    return FABButton(
      size: FABSize.hero,
      variant: FABVariant.gradient,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          ColorTokens.fabBlue,
          ColorTokens.fabCyan,
        ],
      ),
      label: label,
      onPressed: onPressed,
      isEnabled: isEnabled,
      semanticLabel: 'Start recording',
    );
  }
}

/// Microphone FAB - White filled with orange microphone icon
class MicrophoneFAB extends StatelessWidget {
  final VoidCallback? onPressed;
  final FABSize size;
  final bool isEnabled;
  final bool isActive;

  const MicrophoneFAB({
    super.key,
    this.onPressed,
    this.size = FABSize.large,
    this.isEnabled = true,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return FABButton(
      size: size,
      variant: FABVariant.filled,
      backgroundColor: isActive ? ColorTokens.fabOrange : Colors.white,
      icon: Icon(
        Icons.mic,
        color: isActive ? Colors.white : ColorTokens.fabOrange,
      ),
      onPressed: onPressed,
      isEnabled: isEnabled,
      semanticLabel: isActive ? 'Mute microphone' : 'Enable microphone',
    );
  }
}
