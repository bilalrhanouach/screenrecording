import 'package:flutter/material.dart';

class FloatingMenu extends StatelessWidget {
  final bool isRecording;
  final Function(String) onAction;
  final bool isExpanded;
  final VoidCallback onToggle;

  const FloatingMenu({
    super.key,
    required this.isRecording,
    required this.onAction,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    // Custom colors based on user's theme
    final primaryColor = const Color(0xFF13ec5b);
    final surfaceColor = Colors
        .white; // Using white for icons/bg as per ref, but with green accents

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (isExpanded) ...[
          // Record Toggle Button (Top)
          _buildCircleButton(
            size: 56,
            color: isRecording ? Colors.red : surfaceColor,
            iconColor: isRecording ? Colors.white : Colors.red,
            child: isRecording
                ? Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2)))
                : const Icon(Icons.circle, size: 28),
            onTap: () => onAction('record'),
          ),
          const SizedBox(height: 16),

          // Screenshot Button
          _buildCircleButton(
            size: 48,
            color: surfaceColor,
            iconColor: const Color(
                0xFFf97316), // Orange equivalent -> maybe keep orange for functionality distinction? Or use Primary Green?
            // User said: "Use my existing app's design system (colors...)"
            // Existing Primary is Green. So I should use Green.
            child: Icon(Icons.camera_alt, size: 22, color: primaryColor),
            onTap: () => onAction('screenshot'),
          ),
          const SizedBox(height: 16),
        ],

        // Main Button (Video) - Acts as Toggle or Main Action
        // In Ref, this is 'record-v2'.
        // I will make this the Anchor.
        GestureDetector(
          onTap: onToggle, // Toggles expansion
          child: Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: primaryColor,
              shape: BoxShape.circle,
              border:
                  Border.all(color: Colors.white.withOpacity(0.5), width: 4),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))
              ],
            ),
            child: Icon(
              isExpanded ? Icons.close : Icons.videocam,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),

        if (isExpanded) ...[
          const SizedBox(height: 16),
          // Tools Button
          _buildCircleButton(
            size: 48,
            color: surfaceColor,
            child: Icon(Icons.settings, size: 22, color: primaryColor),
            onTap: () => onAction('tools'),
          ),
          const SizedBox(height: 16),

          // Home Button
          _buildCircleButton(
            size: 48,
            color: surfaceColor,
            child: Icon(Icons.home, size: 22, color: primaryColor),
            onTap: () => onAction('home'),
          ),
        ],
      ],
    );
  }

  Widget _buildCircleButton({
    required double size,
    required Color color,
    Color? iconColor,
    required Widget child,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 8, offset: Offset(0, 2))
          ],
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
