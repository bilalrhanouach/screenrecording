import 'package:flutter/material.dart';
import '../core/design_tokens.dart';

class AudioControlTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const AudioControlTile({
    Key? key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Design Specs:
    // - Neutral Surface
    // - Active: Green Border + Green Dot + Green Icon/Text Accent
    // - Inactive: No Border + No Dot + Grey Icon/Text

    final borderColor = isActive ? ColorTokens.accentGreen : Colors.transparent;
    final fgColor =
        isActive ? ColorTokens.accentGreen : ColorTokens.textSecondary;
    final bgColor = ColorTokens.surfaceDark;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: DurationTokens.fast,
        padding: Spacing.all16, // 16pt padding (8pt grid)
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: RadiusTokens.allExtraLarge, // 16pt radius
          border: Border.all(color: borderColor, width: 2), // 2pt border
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Icon(
              icon,
              size: ComponentSizes.iconSizeSmall, // 24pt
              color: fgColor,
            ),

            const SizedBox(
                width: Spacing.spacing8 + Spacing.spacing4), // 12pt gap

            // Label
            Flexible(
              child: Text(
                label,
                style:
                    TypographyTokens.bodySmallMedium.copyWith(color: fgColor),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Active indicator dot
            if (isActive) ...[
              const SizedBox(width: Spacing.spacing8), // 8pt gap
              Container(
                width: 8, // 8pt dot (8pt grid)
                height: 8,
                decoration: BoxDecoration(
                  color: ColorTokens.accentGreen,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: ColorTokens.accentGreen.withOpacity(0.5),
                      blurRadius: Spacing.spacing4, // 4pt blur
                    )
                  ],
                ),
              )
            ]
          ],
        ),
      ),
    );
  }
}
