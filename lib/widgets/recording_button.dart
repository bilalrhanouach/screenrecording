import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:flutter_svg/flutter_svg.dart';
import '../core/design_tokens.dart';

/// Recording button states
enum RecordingState {
  idle,
  recording,
  paused,
}

/// A circular recording button with concentric rings and state-based animations.
///
/// Visual design:
/// - Outer ring: darker green (pulsing in idle state)
/// - Inner ring: bright green
/// - Center: white dot (or stop icon when recording)
///
/// Size: approximately 168pt diameter (spacing_48 * 3.5)
class RecordingButton extends StatefulWidget {
  /// Current state of the recording
  final RecordingState state;

  /// Callback when button is pressed
  final VoidCallback onPressed;

  /// Optional elapsed time to display (for recording state)
  final String? elapsedTime;

  /// Size of the button (default: 168pt)
  final double size;

  const RecordingButton({
    Key? key,
    required this.state,
    required this.onPressed,
    this.elapsedTime,
    this.size = 168.0, // spacing_48 * 3.5
  }) : super(key: key);

  @override
  State<RecordingButton> createState() => _RecordingButtonState();
}

class _RecordingButtonState extends State<RecordingButton>
    with TickerProviderStateMixin {
  // Pulse animation controller (for idle state)
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // Tap feedback animation controller
  late AnimationController _tapController;
  late Animation<double> _tapScaleAnimation;

  // Recording glow animation controller
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  // Rotating dash animation for recording state
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _updateAnimationsForState();
  }

  void _initAnimations() {
    // Pulse animation: opacity 1.0 → 0.6 → 1.0 over 2 seconds
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _pulseAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.6)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.6, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]).animate(_pulseController);

    // Tap feedback: scale 1.0 → 0.98 → 1.0 over 150ms
    _tapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _tapScaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.98)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.98, end: 1.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 50,
      ),
    ]).animate(_tapController);

    // Glow animation for recording state
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _glowAnimation = Tween<double>(begin: 0.3, end: 0.6).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    // Rotation for recording indicator
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
  }

  void _updateAnimationsForState() {
    switch (widget.state) {
      case RecordingState.idle:
        _pulseController.repeat();
        _glowController.stop();
        _rotationController.stop();
        break;
      case RecordingState.recording:
        _pulseController.stop();
        _glowController.repeat(reverse: true);
        _rotationController.repeat();
        break;
      case RecordingState.paused:
        _pulseController.stop();
        _glowController.stop();
        _rotationController.stop();
        break;
    }
  }

  @override
  void didUpdateWidget(RecordingButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.state != widget.state) {
      _updateAnimationsForState();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _tapController.dispose();
    _glowController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _tapController.forward(from: 0);
  }

  void _handleTapUp(TapUpDetails details) {
    widget.onPressed();
  }

  void _handleTapCancel() {
    _tapController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = MediaQuery.of(context).disableAnimations;

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _tapScaleAnimation,
          _pulseAnimation,
          _glowAnimation,
          _rotationController,
        ]),
        builder: (context, child) {
          return Transform.scale(
            scale: _tapScaleAnimation.value,
            child: SizedBox(
              width: widget.size,
              height: widget.size,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer ring (pulsing in idle, glow in recording)
                  _buildOuterRing(reduceMotion),

                  // Recording progress indicator (only in recording state)
                  if (widget.state == RecordingState.recording)
                    _buildRecordingIndicator(),

                  // Inner ring
                  _buildInnerRing(),

                  // Center content (dot or stop icon)
                  _buildCenterContent(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOuterRing(bool reduceMotion) {
    final double outerSize = widget.size;
    final Color ringColor = _getOuterRingColor();

    double opacity = 1.0;
    if (widget.state == RecordingState.idle && !reduceMotion) {
      opacity = _pulseAnimation.value;
    }

    return Container(
      width: outerSize,
      height: outerSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: ringColor.withOpacity(opacity * 0.5),
          width: 3,
        ),
        // Subtle glow for recording state (no heavy shadows)
        boxShadow: widget.state == RecordingState.recording
            ? [
                BoxShadow(
                  color: ColorTokens.errorRed
                      .withOpacity(_glowAnimation.value * 0.3),
                  blurRadius: 16,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
    );
  }

  Widget _buildRecordingIndicator() {
    return SizedBox(
      width: widget.size - 8,
      height: widget.size - 8,
      child: RotationTransition(
        turns: _rotationController,
        child: CustomPaint(
          painter: _DashedCirclePainter(
            color: ColorTokens.errorRed,
            strokeWidth: 3,
            dashCount: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildInnerRing() {
    final double innerSize = widget.size * 0.7; // 70% of outer

    // Get gradient colors based on state
    final List<Color> gradientColors = _getInnerRingGradientColors();

    return Container(
      width: innerSize,
      height: innerSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // Diagonal gradient from bottom-left to top-right
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: gradientColors,
        ),
      ),
    );
  }

  /// Returns gradient colors for the inner ring based on state.
  /// Keeps the same hue, varies lightness by ~10-15 points.
  List<Color> _getInnerRingGradientColors() {
    switch (widget.state) {
      case RecordingState.idle:
        // New blue gradient from FAB design system
        return [
          ColorTokens.fabPrimaryRestStart, // Blue (#0099FF)
          ColorTokens.fabPrimaryRestEnd, // Cyan (#00E5F5)
        ];
      case RecordingState.recording:
        // Danger red from FAB design system
        return [
          ColorTokens.fabDangerPressed, // Darker red (#D42430)
          ColorTokens.fabDangerRest, // Brighter red (#FB2C36)
        ];
      case RecordingState.paused:
        return [
          const Color(0xFFCC7A00), // Darker orange
          const Color(0xFFFFAA33), // Brighter orange
        ];
    }
  }

  Widget _buildCenterContent() {
    final double centerSize = widget.size * 0.35; // 35% of outer

    return AnimatedSwitcher(
      duration: DurationTokens.fast,
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: animation,
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      child: widget.state == RecordingState.recording
          ? Icon(
              Icons.stop_rounded,
              key: const ValueKey('stop'),
              size: centerSize * 0.8,
              color: ColorTokens.textPrimary,
            )
          : widget.state == RecordingState.paused
              ? Icon(
                  Icons.play_arrow_rounded,
                  key: const ValueKey('play'),
                  size: centerSize * 0.8,
                  color: ColorTokens.textPrimary,
                )
              : SvgPicture.asset(
                  'assets/record_fab_icon.svg',
                  key: const ValueKey('mic_icon'),
                  width: centerSize * 0.6,
                  height: centerSize * 0.6,
                  colorFilter: const ColorFilter.mode(
                    ColorTokens.textPrimary,
                    BlendMode.srcIn,
                  ),
                ),
    );
  }

  Color _getOuterRingColor() {
    switch (widget.state) {
      case RecordingState.idle:
        return ColorTokens.fabPrimaryRestStart; // Blue instead of green
      case RecordingState.recording:
        return ColorTokens.fabDangerRest;
      case RecordingState.paused:
        return ColorTokens.warningOrange;
    }
  }

  Color _getInnerRingColor() {
    switch (widget.state) {
      case RecordingState.idle:
        return ColorTokens.fabPrimaryRestEnd; // Cyan instead of green
      case RecordingState.recording:
        return ColorTokens.fabDangerRest;
      case RecordingState.paused:
        return ColorTokens.warningOrange;
    }
  }
}

/// Custom painter for dashed circle (recording indicator)
class _DashedCirclePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final int dashCount;

  _DashedCirclePainter({
    required this.color,
    required this.strokeWidth,
    required this.dashCount,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final dashAngle = (2 * math.pi) / dashCount;
    final dashLength = dashAngle * 0.6; // 60% dash, 40% gap

    for (int i = 0; i < dashCount; i++) {
      final startAngle = i * dashAngle - math.pi / 2;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        dashLength,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashCount != dashCount;
  }
}
