import 'package:flutter/material.dart';
import 'dart:ui';
import '../core/design_tokens.dart';

/// Data for a navigation item
class NavItemData {
  final IconData icon;
  final IconData? activeIcon;
  final String label;

  const NavItemData({
    required this.icon,
    this.activeIcon,
    required this.label,
  });
}

/// A custom floating bottom navigation bar with consistent styling and animations.
///
/// Features:
/// - Glassmorphism effect with blur backdrop
/// - Pill-shaped active indicator
/// - Animated color and scale transitions
/// - Equal spacing between items
/// - Consistent icon sizing (24pt) and label styling (12pt)
class FloatingBottomNav extends StatelessWidget {
  /// List of navigation items
  final List<NavItemData> items;

  /// Currently selected index
  final int selectedIndex;

  /// Callback when an item is tapped
  final ValueChanged<int> onItemTapped;

  /// Height of the navigation bar
  final double height;

  /// Whether to show labels
  final bool showLabels;

  const FloatingBottomNav({
    Key? key,
    required this.items,
    required this.selectedIndex,
    required this.onItemTapped,
    this.height = 72,
    this.showLabels = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: RadiusTokens.allFull,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: height,
          padding: EdgeInsets.symmetric(
            horizontal: Spacing.spacing16,
            vertical: Spacing.spacing8,
          ),
          decoration: BoxDecoration(
            // Darker glass effect
            color: ColorTokens.backgroundDark.withOpacity(0.85),
            borderRadius: RadiusTokens.allFull,
            border: Border.all(
              color: ColorTokens.textPrimary.withOpacity(0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(
              items.length,
              (index) => _NavItem(
                data: items[index],
                isSelected: selectedIndex == index,
                showLabel: showLabels,
                onTap: () => onItemTapped(index),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Individual navigation item with animations
class _NavItem extends StatelessWidget {
  final NavItemData data;
  final bool isSelected;
  final bool showLabel;
  final VoidCallback onTap;

  const _NavItem({
    required this.data,
    required this.isSelected,
    required this.showLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: DurationTokens.normal, // 250ms
        curve: CurveTokens.standard,
        padding: EdgeInsets.symmetric(
          horizontal: Spacing.spacing8 + Spacing.spacing4, // 12pt
          vertical: Spacing.spacing4, // 4pt
        ),
        decoration: BoxDecoration(
          // Pill-shaped background for active item
          color: isSelected
              ? ColorTokens.accentGreen.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: RadiusTokens.allFull,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon with animation
            AnimatedScale(
              scale: isSelected ? 1.05 : 1.0,
              duration: DurationTokens.fast,
              curve: CurveTokens.decelerate,
              child: Icon(
                isSelected ? (data.activeIcon ?? data.icon) : data.icon,
                color: isSelected
                    ? ColorTokens.accentGreen
                    : ColorTokens.textSecondary,
                size: ComponentSizes.iconSizeSmall, // 24pt
              ),
            ),

            // Label
            if (showLabel) ...[
              const SizedBox(height: 2), // Small gap
              AnimatedDefaultTextStyle(
                duration: DurationTokens.normal,
                curve: CurveTokens.standard,
                style: TextStyle(
                  color: isSelected
                      ? ColorTokens.accentGreen
                      : ColorTokens.textSecondary,
                  fontSize: 11, // Smaller label to fit
                  fontWeight: isSelected
                      ? TypographyTokens.fontWeightMedium
                      : TypographyTokens.fontWeightRegular,
                ),
                child: Text(data.label),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Alternative: A more minimal bottom nav without the floating style
class MinimalBottomNav extends StatelessWidget {
  final List<NavItemData> items;
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;

  const MinimalBottomNav({
    Key? key,
    required this.items,
    required this.selectedIndex,
    required this.onItemTapped,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ComponentSizes.bottomNavHeight, // 64pt
      padding: Spacing.horizontal16,
      decoration: BoxDecoration(
        color: ColorTokens.surfaceDark,
        border: Border(
          top: BorderSide(
            color: ColorTokens.borderDark.withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(
          items.length,
          (index) => _MinimalNavItem(
            data: items[index],
            isSelected: selectedIndex == index,
            onTap: () => onItemTapped(index),
          ),
        ),
      ),
    );
  }
}

class _MinimalNavItem extends StatelessWidget {
  final NavItemData data;
  final bool isSelected;
  final VoidCallback onTap;

  const _MinimalNavItem({
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Spacing.spacing8,
          vertical: Spacing.spacing8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated icon
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: isSelected ? 1.0 : 0.0),
              duration: DurationTokens.normal,
              curve: CurveTokens.standard,
              builder: (context, value, child) {
                final color = Color.lerp(
                  ColorTokens.textSecondary,
                  ColorTokens.accentGreen,
                  value,
                )!;
                return Icon(
                  isSelected ? (data.activeIcon ?? data.icon) : data.icon,
                  color: color,
                  size: ComponentSizes.iconSizeSmall,
                );
              },
            ),

            const SizedBox(height: Spacing.spacing4),

            // Label with animated color
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: isSelected ? 1.0 : 0.0),
              duration: DurationTokens.normal,
              curve: CurveTokens.standard,
              builder: (context, value, child) {
                final color = Color.lerp(
                  ColorTokens.textSecondary,
                  ColorTokens.accentGreen,
                  value,
                )!;
                return Text(
                  data.label,
                  style: TextStyle(
                    color: color,
                    fontSize: TypographyTokens.fontSizeLabel,
                    fontWeight: value > 0.5
                        ? TypographyTokens.fontWeightMedium
                        : TypographyTokens.fontWeightRegular,
                  ),
                );
              },
            ),

            // Active underline indicator
            AnimatedContainer(
              duration: DurationTokens.normal,
              curve: CurveTokens.standard,
              height: 4,
              width: isSelected ? 24 : 0,
              margin: EdgeInsets.only(top: Spacing.spacing4),
              decoration: BoxDecoration(
                color: ColorTokens.accentGreen,
                borderRadius: RadiusTokens.allFull,
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: ColorTokens.accentGreen.withOpacity(0.4),
                          blurRadius: 8,
                        ),
                      ]
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
