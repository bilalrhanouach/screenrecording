import 'package:flutter/material.dart';

class TopToolbar extends StatelessWidget {
  final bool isRecording;
  final Function(String) onAction;

  const TopToolbar({
    super.key,
    required this.isRecording,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF13ec5b);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildToolButton(
                icon: Icons.videocam,
                label: "RECORD",
                isActive: isRecording,
                activeColor: Colors.red,
                defaultColor: primaryColor,
                onTap: () => onAction('record'),
              ),
              _buildToolButton(
                icon: Icons.camera_alt,
                label: "SCREENSHOT",
                defaultColor: primaryColor,
                onTap: () => onAction('screenshot'),
              ),
              _buildToolButton(
                icon: Icons.settings,
                label: "TOOLS",
                defaultColor: primaryColor,
                onTap: () => onAction('tools'),
              ),
              _buildToolButton(
                icon: Icons.home,
                label: "HOME",
                defaultColor: primaryColor,
                onTap: () => onAction('home'),
              ),
              _buildToolButton(
                icon: Icons.close,
                label: "EXIT",
                defaultColor: Colors.red,
                isDangerous: true,
                onTap: () => onAction('exit'),
              ),
            ],
          ),
        ),
        // Down Arrow Indicator
        Transform.translate(
          offset: const Offset(0, -8),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.5),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_drop_down, color: Colors.grey),
          ),
        ),
      ],
    );
  }

  Widget _buildToolButton({
    required IconData icon,
    required String label,
    bool isActive = false,
    Color activeColor = Colors.red,
    required Color defaultColor,
    bool isDangerous = false,
    required VoidCallback onTap,
  }) {
    final color =
        isActive ? activeColor : (isDangerous ? Colors.red : defaultColor);
    final bgColor = isActive ? Colors.red.withOpacity(0.1) : Colors.transparent;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 24, color: color),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
