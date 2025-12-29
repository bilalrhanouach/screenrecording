import 'package:flutter/material.dart';
import '../core/design_tokens.dart';

/// Data model for a recording
class RecordingData {
  final String id;
  final String name;
  final Duration duration;
  final int fileSizeBytes;
  final DateTime timestamp;
  final String? thumbnailPath;

  const RecordingData({
    required this.id,
    required this.name,
    required this.duration,
    required this.fileSizeBytes,
    required this.timestamp,
    this.thumbnailPath,
  });

  /// Formats the duration as MM:SS or HH:MM:SS
  String get formattedDuration {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Formats file size as human readable (KB, MB, GB)
  String get formattedFileSize {
    if (fileSizeBytes < 1024) {
      return '$fileSizeBytes B';
    } else if (fileSizeBytes < 1024 * 1024) {
      return '${(fileSizeBytes / 1024).toStringAsFixed(1)} KB';
    } else if (fileSizeBytes < 1024 * 1024 * 1024) {
      return '${(fileSizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    } else {
      return '${(fileSizeBytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
  }

  /// Formats timestamp as relative time (Just now, 5 min ago, Yesterday, etc.)
  String get formattedTimestamp {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hr ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }
}

/// A card widget that displays the most recent recording with metadata.
///
/// Features:
/// - Play button for quick playback access
/// - Recording name, duration, file size, and timestamp
/// - Three-dot menu for additional actions
/// - Subtle shadow (secondary to REC button)
class RecentRecordingCard extends StatelessWidget {
  /// The recording data to display
  final RecordingData recording;

  /// Callback when play button is tapped
  final VoidCallback? onPlayTap;

  /// Callback when the card itself is tapped
  final VoidCallback? onCardTap;

  /// Callback when menu item is selected
  final void Function(String action)? onMenuAction;

  /// Whether to show the menu button
  final bool showMenu;

  const RecentRecordingCard({
    Key? key,
    required this.recording,
    this.onPlayTap,
    this.onCardTap,
    this.onMenuAction,
    this.showMenu = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCardTap,
      child: Container(
        padding: Spacing.all16, // 16pt padding
        decoration: BoxDecoration(
          // Subtle diagonal gradient for polished look
          gradient: const LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [
              Color(0xFF1A1A1A), // Darker (bottom-left)
              Color(0xFF2A2A2A), // Slightly lighter (top-right)
            ],
          ),
          borderRadius: RadiusTokens.allExtraLarge, // 16pt radius
          // Standard soft shadow: Y=16, blur=32, spread=-2, opacity=0.15
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              offset: const Offset(0, 16),
              blurRadius: 32,
              spreadRadius: -2,
            ),
          ],
          border: Border.all(
            color: ColorTokens.textPrimary.withOpacity(0.05),
            width: 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Play button
            _buildPlayButton(),

            const SizedBox(width: Spacing.spacing16), // 16pt gap

            // Recording info (name, metadata)
            Expanded(
              child: _buildRecordingInfo(),
            ),

            // Menu button
            if (showMenu) ...[
              const SizedBox(width: Spacing.spacing8), // 8pt gap
              _buildMenuButton(context),
            ],
          ],
        ),
      ),
    );
  }

  /// Builds the play button on the left side.
  Widget _buildPlayButton() {
    return GestureDetector(
      onTap: onPlayTap,
      child: Container(
        width: ComponentSizes.iconSizeLarge + Spacing.spacing4, // 48pt
        height: ComponentSizes.iconSizeLarge + Spacing.spacing4, // 48pt
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: ColorTokens.accentGreen.withOpacity(0.15),
          border: Border.all(
            color: ColorTokens.accentGreen.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Center(
          child: Icon(
            Icons.play_arrow_rounded,
            color: ColorTokens.accentGreen,
            size: ComponentSizes.iconSizeMedium, // 32pt
          ),
        ),
      ),
    );
  }

  /// Builds the recording info section.
  Widget _buildRecordingInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Recording name - 16pt, medium weight, white
        Text(
          recording.name,
          style: TypographyTokens.bodyMedium.copyWith(
            color: ColorTokens.textPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),

        const SizedBox(height: Spacing.spacing4), // 4pt gap

        // Timestamp - 12pt, regular, gray
        Text(
          recording.formattedTimestamp,
          style: TypographyTokens.labelRegular.copyWith(
            color: ColorTokens.textSecondary,
          ),
        ),

        const SizedBox(height: Spacing.spacing4), // 4pt gap

        // File info (duration + size) - 12pt, regular, gray
        // Using a simple text row to prevent overflow
        Text(
          '${recording.formattedDuration} • ${recording.formattedFileSize}',
          style: TypographyTokens.labelRegular.copyWith(
            color: ColorTokens.textSecondary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  /// Builds the three-dot menu button.
  Widget _buildMenuButton(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: onMenuAction,
      icon: Icon(
        Icons.more_vert,
        color: ColorTokens.textSecondary,
        size: ComponentSizes.iconSizeSmall, // 24pt
      ),
      constraints: BoxConstraints(
        minWidth: ComponentSizes.iconSizeLarge, // 44pt touch target
        minHeight: ComponentSizes.iconSizeLarge,
      ),
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: RadiusTokens.allMedium,
      ),
      color: ColorTokens.surfaceDark,
      itemBuilder: (context) => [
        _buildMenuItem(
          icon: Icons.play_arrow_rounded,
          label: 'Play',
          value: 'play',
        ),
        _buildMenuItem(
          icon: Icons.share_outlined,
          label: 'Share',
          value: 'share',
        ),
        _buildMenuItem(
          icon: Icons.edit_outlined,
          label: 'Rename',
          value: 'rename',
        ),
        _buildMenuItem(
          icon: Icons.info_outline,
          label: 'Details',
          value: 'details',
        ),
        const PopupMenuDivider(),
        _buildMenuItem(
          icon: Icons.delete_outline,
          label: 'Delete',
          value: 'delete',
          isDestructive: true,
        ),
      ],
    );
  }

  /// Helper to build a popup menu item.
  PopupMenuItem<String> _buildMenuItem({
    required IconData icon,
    required String label,
    required String value,
    bool isDestructive = false,
  }) {
    final color =
        isDestructive ? ColorTokens.errorRed : ColorTokens.textPrimary;

    return PopupMenuItem<String>(
      value: value,
      height: ComponentSizes.formFieldHeight, // 48pt
      child: Row(
        children: [
          Icon(
            icon,
            color: color,
            size: 20,
          ),
          const SizedBox(width: Spacing.spacing8 + Spacing.spacing4), // 12pt
          Text(
            label,
            style: TypographyTokens.bodySmallRegular.copyWith(
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// A compact variant of RecentRecordingCard for list views.
class CompactRecordingCard extends StatelessWidget {
  final RecordingData recording;
  final VoidCallback? onTap;
  final VoidCallback? onPlayTap;

  const CompactRecordingCard({
    Key? key,
    required this.recording,
    this.onTap,
    this.onPlayTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Spacing.spacing16,
          vertical: Spacing.spacing8 + Spacing.spacing4, // 12pt
        ),
        decoration: BoxDecoration(
          color: ColorTokens.surfaceDark,
          borderRadius: RadiusTokens.allLarge, // 12pt
        ),
        child: Row(
          children: [
            // Play icon
            GestureDetector(
              onTap: onPlayTap,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorTokens.accentGreen.withOpacity(0.1),
                ),
                child: Center(
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: ColorTokens.accentGreen,
                    size: 24,
                  ),
                ),
              ),
            ),

            const SizedBox(width: Spacing.spacing8 + Spacing.spacing4), // 12pt

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    recording.name,
                    style: TypographyTokens.bodySmallMedium.copyWith(
                      color: ColorTokens.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${recording.formattedDuration} • ${recording.formattedFileSize}',
                    style: TypographyTokens.labelRegular.copyWith(
                      color: ColorTokens.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Timestamp
            Text(
              recording.formattedTimestamp,
              style: TypographyTokens.labelRegular.copyWith(
                color: ColorTokens.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Skeleton loader for RecentRecordingCard that shows during data loading.
/// Uses shimmer animation to indicate content is loading.
class RecentRecordingCardSkeleton extends StatefulWidget {
  const RecentRecordingCardSkeleton({Key? key}) : super(key: key);

  @override
  State<RecentRecordingCardSkeleton> createState() =>
      _RecentRecordingCardSkeletonState();
}

class _RecentRecordingCardSkeletonState
    extends State<RecentRecordingCardSkeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _shimmerAnimation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmerAnimation,
      builder: (context, child) {
        return Container(
          padding: Spacing.all16,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                Color(0xFF1A1A1A),
                Color(0xFF2A2A2A),
              ],
            ),
            borderRadius: RadiusTokens.allExtraLarge,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                offset: const Offset(0, 16),
                blurRadius: 32,
                spreadRadius: -2,
              ),
            ],
            border: Border.all(
              color: ColorTokens.textPrimary.withOpacity(0.05),
              width: 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Play button skeleton
              _buildShimmerCircle(48),

              const SizedBox(width: Spacing.spacing16),

              // Recording info skeleton
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Title skeleton
                    _buildShimmerBox(width: 140, height: 16),
                    const SizedBox(height: Spacing.spacing8),
                    // Timestamp skeleton
                    _buildShimmerBox(width: 80, height: 12),
                    const SizedBox(height: Spacing.spacing4),
                    // File info skeleton
                    _buildShimmerBox(width: 100, height: 12),
                  ],
                ),
              ),

              const SizedBox(width: Spacing.spacing8),

              // Menu button skeleton
              _buildShimmerCircle(24),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShimmerBox({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: RadiusTokens.allSmall,
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            ColorTokens.surfaceDark,
            ColorTokens.surfaceDark.withOpacity(0.5),
            ColorTokens.surfaceDark,
          ],
          stops: [
            (_shimmerAnimation.value - 1).clamp(0.0, 1.0),
            _shimmerAnimation.value.clamp(0.0, 1.0),
            (_shimmerAnimation.value + 1).clamp(0.0, 1.0),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerCircle(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            ColorTokens.surfaceDark,
            ColorTokens.surfaceDark.withOpacity(0.5),
            ColorTokens.surfaceDark,
          ],
          stops: [
            (_shimmerAnimation.value - 1).clamp(0.0, 1.0),
            _shimmerAnimation.value.clamp(0.0, 1.0),
            (_shimmerAnimation.value + 1).clamp(0.0, 1.0),
          ],
        ),
      ),
    );
  }
}

/// A wrapper that shows skeleton while loading and smoothly transitions to the real card.
/// Ensures minimum display time of 300-500ms to avoid jarring flash.
class LoadingRecordingCard extends StatefulWidget {
  /// The recording data (null while loading)
  final RecordingData? recording;

  /// Whether data is currently loading
  final bool isLoading;

  /// Callback when play button is tapped
  final VoidCallback? onPlayTap;

  /// Callback when the card is tapped
  final VoidCallback? onCardTap;

  /// Callback when menu action is selected
  final void Function(String action)? onMenuAction;

  /// Minimum time to show skeleton (prevents jarring flash)
  final Duration minLoadingDuration;

  const LoadingRecordingCard({
    Key? key,
    this.recording,
    this.isLoading = true,
    this.onPlayTap,
    this.onCardTap,
    this.onMenuAction,
    this.minLoadingDuration = const Duration(milliseconds: 400),
  }) : super(key: key);

  @override
  State<LoadingRecordingCard> createState() => _LoadingRecordingCardState();
}

class _LoadingRecordingCardState extends State<LoadingRecordingCard> {
  bool _showSkeleton = true;
  DateTime? _loadStartTime;

  @override
  void initState() {
    super.initState();
    _loadStartTime = DateTime.now();
    if (!widget.isLoading && widget.recording != null) {
      _showSkeleton = false;
    }
  }

  @override
  void didUpdateWidget(LoadingRecordingCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Handle transition from loading to loaded
    if (oldWidget.isLoading && !widget.isLoading && widget.recording != null) {
      _handleLoadComplete();
    }

    // Handle transition from loaded to loading
    if (!oldWidget.isLoading && widget.isLoading) {
      _loadStartTime = DateTime.now();
      setState(() => _showSkeleton = true);
    }
  }

  void _handleLoadComplete() async {
    final elapsed = DateTime.now().difference(_loadStartTime ?? DateTime.now());
    final remaining = widget.minLoadingDuration - elapsed;

    if (remaining > Duration.zero) {
      await Future.delayed(remaining);
    }

    if (mounted) {
      setState(() => _showSkeleton = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: DurationTokens.normal,
      switchInCurve: CurveTokens.decelerate,
      switchOutCurve: CurveTokens.accelerate,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      child: _showSkeleton || widget.recording == null
          ? const RecentRecordingCardSkeleton(key: ValueKey('skeleton'))
          : RecentRecordingCard(
              key: const ValueKey('card'),
              recording: widget.recording!,
              onPlayTap: widget.onPlayTap,
              onCardTap: widget.onCardTap,
              onMenuAction: widget.onMenuAction,
            ),
    );
  }
}
