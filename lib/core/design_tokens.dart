import 'package:flutter/material.dart';

/// ============================================================================
/// DESIGN TOKENS - Single Source of Truth
/// ============================================================================
/// This file contains all design constants for the app including spacing,
/// typography, colors, component sizes, shadows, and border radii.
///
/// All values follow the 8pt grid principle for consistent visual rhythm.
///
/// To change the app's design, update values here only.
/// ============================================================================

// =============================================================================
// SPACING SCALE (8pt Grid System)
// =============================================================================
/// Spacing tokens following the 8pt grid principle.
/// Use these for margins, padding, and gaps.
abstract class Spacing {
  /// Extra small spacing: 4pt
  static const double spacing4 = 4.0;

  /// Small spacing: 8pt (base unit)
  static const double spacing8 = 8.0;

  /// Medium spacing: 16pt
  static const double spacing16 = 16.0;

  /// Large spacing: 24pt
  static const double spacing24 = 24.0;

  /// Extra large spacing: 32pt
  static const double spacing32 = 32.0;

  /// XXL spacing: 48pt
  static const double spacing48 = 48.0;

  // Convenient EdgeInsets shortcuts
  static const EdgeInsets all4 = EdgeInsets.all(spacing4);
  static const EdgeInsets all8 = EdgeInsets.all(spacing8);
  static const EdgeInsets all16 = EdgeInsets.all(spacing16);
  static const EdgeInsets all24 = EdgeInsets.all(spacing24);
  static const EdgeInsets all32 = EdgeInsets.all(spacing32);
  static const EdgeInsets all48 = EdgeInsets.all(spacing48);

  static const EdgeInsets horizontal4 =
      EdgeInsets.symmetric(horizontal: spacing4);
  static const EdgeInsets horizontal8 =
      EdgeInsets.symmetric(horizontal: spacing8);
  static const EdgeInsets horizontal16 =
      EdgeInsets.symmetric(horizontal: spacing16);
  static const EdgeInsets horizontal24 =
      EdgeInsets.symmetric(horizontal: spacing24);
  static const EdgeInsets horizontal32 =
      EdgeInsets.symmetric(horizontal: spacing32);

  static const EdgeInsets vertical4 = EdgeInsets.symmetric(vertical: spacing4);
  static const EdgeInsets vertical8 = EdgeInsets.symmetric(vertical: spacing8);
  static const EdgeInsets vertical16 =
      EdgeInsets.symmetric(vertical: spacing16);
  static const EdgeInsets vertical24 =
      EdgeInsets.symmetric(vertical: spacing24);
  static const EdgeInsets vertical32 =
      EdgeInsets.symmetric(vertical: spacing32);
}

// =============================================================================
// TYPOGRAPHY
// =============================================================================
/// Typography tokens for consistent text styling.
abstract class TypographyTokens {
  // ---------------------------------------------------------------------------
  // Font Sizes
  // ---------------------------------------------------------------------------
  /// Small label size: 12pt
  static const double fontSizeLabel = 12.0;

  /// Body small size: 14pt
  static const double fontSizeBodySmall = 14.0;

  /// Body regular size: 16pt
  static const double fontSizeBody = 16.0;

  /// Title size: 24pt
  static const double fontSizeTitle = 24.0;

  /// Large title/Hero size: 32pt
  static const double fontSizeHero = 32.0;

  // ---------------------------------------------------------------------------
  // Font Weights
  // ---------------------------------------------------------------------------
  /// Regular weight: 400
  static const FontWeight fontWeightRegular = FontWeight.w400;

  /// Medium weight: 500
  static const FontWeight fontWeightMedium = FontWeight.w500;

  /// Bold weight: 700
  static const FontWeight fontWeightBold = FontWeight.w700;

  // ---------------------------------------------------------------------------
  // Pre-built Text Styles
  // ---------------------------------------------------------------------------
  /// Label style - 12pt regular
  static const TextStyle labelRegular = TextStyle(
    fontSize: fontSizeLabel,
    fontWeight: fontWeightRegular,
  );

  /// Label style - 12pt medium
  static const TextStyle labelMedium = TextStyle(
    fontSize: fontSizeLabel,
    fontWeight: fontWeightMedium,
  );

  /// Label style - 12pt bold
  static const TextStyle labelBold = TextStyle(
    fontSize: fontSizeLabel,
    fontWeight: fontWeightBold,
  );

  /// Body small style - 14pt regular
  static const TextStyle bodySmallRegular = TextStyle(
    fontSize: fontSizeBodySmall,
    fontWeight: fontWeightRegular,
  );

  /// Body small style - 14pt medium
  static const TextStyle bodySmallMedium = TextStyle(
    fontSize: fontSizeBodySmall,
    fontWeight: fontWeightMedium,
  );

  /// Body small style - 14pt bold
  static const TextStyle bodySmallBold = TextStyle(
    fontSize: fontSizeBodySmall,
    fontWeight: fontWeightBold,
  );

  /// Body style - 16pt regular
  static const TextStyle bodyRegular = TextStyle(
    fontSize: fontSizeBody,
    fontWeight: fontWeightRegular,
  );

  /// Body style - 16pt medium
  static const TextStyle bodyMedium = TextStyle(
    fontSize: fontSizeBody,
    fontWeight: fontWeightMedium,
  );

  /// Body style - 16pt bold
  static const TextStyle bodyBold = TextStyle(
    fontSize: fontSizeBody,
    fontWeight: fontWeightBold,
  );

  /// Title style - 24pt regular
  static const TextStyle titleRegular = TextStyle(
    fontSize: fontSizeTitle,
    fontWeight: fontWeightRegular,
  );

  /// Title style - 24pt medium
  static const TextStyle titleMedium = TextStyle(
    fontSize: fontSizeTitle,
    fontWeight: fontWeightMedium,
  );

  /// Title style - 24pt bold
  static const TextStyle titleBold = TextStyle(
    fontSize: fontSizeTitle,
    fontWeight: fontWeightBold,
  );

  /// Hero style - 32pt bold
  static const TextStyle heroBold = TextStyle(
    fontSize: fontSizeHero,
    fontWeight: fontWeightBold,
  );
}

// =============================================================================
// COLORS
// =============================================================================
/// Color tokens for consistent theming across the app.
abstract class ColorTokens {
  // ---------------------------------------------------------------------------
  // Primary / Accent Colors
  // ---------------------------------------------------------------------------
  /// Accent green - primary action color
  static const Color accentGreen = Color(0xFF00D06C);

  /// Accent green light variant
  static const Color accentGreenLight = Color(0xFF00FF66);

  /// Accent green dark variant
  static const Color accentGreenDark = Color(0xFF00A855);

  // ---------------------------------------------------------------------------
  // Background Colors
  // ---------------------------------------------------------------------------
  /// White background
  static const Color backgroundWhite = Color(0xFFFFFFFF);

  /// Light gray background (off-white)
  static const Color backgroundLight = Color(0xFFF5F5F5);

  /// Dark background
  static const Color backgroundDark = Color(0xFF0A0E0C);

  /// Surface dark (cards, dialogs on dark theme)
  static const Color surfaceDark = Color(0xFF1E1E1E);

  // ---------------------------------------------------------------------------
  // Text Colors
  // ---------------------------------------------------------------------------
  /// Dark gray text with accent hint
  static const Color textDarkGray = Color(0xFF2D3A35);

  /// Primary text (white for dark theme)
  static const Color textPrimary = Color(0xFFFFFFFF);

  /// Secondary text (muted gray)
  static const Color textSecondary = Color(0xFF9CA3AF);

  /// Tertiary text (even more muted)
  static const Color textTertiary = Color(0xFF6B7280);

  /// Text on light background
  static const Color textOnLight = Color(0xFF1F1F1F);

  // ---------------------------------------------------------------------------
  // Secondary / Accent Colors
  // ---------------------------------------------------------------------------
  /// Purple accent
  static const Color accentPurple = Color(0xFF7B61FF);

  /// Orange accent
  static const Color accentOrange = Color(0xFFFF6B4A);

  /// Blue accent
  static const Color accentBlue = Color(0xFF4A9EFF);

  /// Teal accent
  static const Color accentTeal = Color(0xFF14B8A6);

  // ---------------------------------------------------------------------------
  // Semantic Colors
  // ---------------------------------------------------------------------------
  /// Error / Destructive red
  static const Color errorRed = Color(0xFFEF4444);

  /// Warning orange
  static const Color warningOrange = Color(0xFFF59E0B);

  /// Success green
  static const Color successGreen = Color(0xFF10B981);

  /// Info blue
  static const Color infoBlue = Color(0xFF3B82F6);

  // ---------------------------------------------------------------------------
  // Border / Divider Colors
  // ---------------------------------------------------------------------------
  /// Light border color
  static const Color borderLight = Color(0xFFE5E7EB);

  /// Dark border color
  static const Color borderDark = Color(0xFF374151);

  /// Subtle divider on dark
  static const Color dividerDark = Color(0xFF2D2D2D);

  // ---------------------------------------------------------------------------
  // FAB Colors (Floating Action Button) - Complete Color System
  // ---------------------------------------------------------------------------
  // 5 Color Categories: Primary, Success, Danger, Accent, Neutral
  // 4 States: Rest, Hover, Pressed, Disabled
  // Light and Dark mode variants
  // ---------------------------------------------------------------------------

  // ==========================================================================
  // LIGHT MODE COLORS
  // ==========================================================================

  // --- PRIMARY (Blue Gradient - Main Record FAB) ---
  /// Primary rest - gradient start
  static const Color fabPrimaryRestStart = Color(0xFF0099FF);

  /// Primary rest - gradient end
  static const Color fabPrimaryRestEnd = Color(0xFF00E5F5);

  /// Primary hover - brighter (+10% brightness)
  static const Color fabPrimaryHoverStart = Color(0xFF00B4FF);
  static const Color fabPrimaryHoverEnd = Color(0xFF00F5FF);

  /// Primary pressed - darker (-15% brightness)
  static const Color fabPrimaryPressedStart = Color(0xFF0077CC);
  static const Color fabPrimaryPressedEnd = Color(0xFF00C4D4);

  /// Primary disabled - desaturated
  static const Color fabPrimaryDisabledStart = Color(0xFF7ABAD9);
  static const Color fabPrimaryDisabledEnd = Color(0xFF80D6E5);

  // --- SUCCESS (Green - Add/Plus FAB) ---
  /// Success rest
  static const Color fabSuccessRest = Color(0xFF38B680);

  /// Success hover (+10% brightness)
  static const Color fabSuccessHover = Color(0xFF4CAF7E);

  /// Success pressed (-15% brightness)
  static const Color fabSuccessPressed = Color(0xFF2D9A6A);

  /// Success disabled (-40% saturation, -20% brightness)
  static const Color fabSuccessDisabled = Color(0xFF7AB89E);

  // --- DANGER (Red - Delete/Pause FAB) ---
  /// Danger rest
  static const Color fabDangerRest = Color(0xFFFB2C36);

  /// Danger hover (+10% brightness)
  static const Color fabDangerHover = Color(0xFFFF4D55);

  /// Danger pressed (-15% brightness)
  static const Color fabDangerPressed = Color(0xFFD42430);

  /// Danger disabled
  static const Color fabDangerDisabled = Color(0xFFE88A8F);

  // --- ACCENT (Orange - Settings FAB) ---
  /// Accent rest
  static const Color fabAccentRest = Color(0xFFFF6900);

  /// Accent hover (+10% brightness)
  static const Color fabAccentHover = Color(0xFFFF8533);

  /// Accent pressed (-15% brightness)
  static const Color fabAccentPressed = Color(0xFFD95A00);

  /// Accent disabled
  static const Color fabAccentDisabled = Color(0xFFE5A870);

  // --- NEUTRAL (White/Gray - Microphone FAB) ---
  /// Neutral rest background
  static const Color fabNeutralRestBg = Color(0xFFFFFFFF);

  /// Neutral rest icon color
  static const Color fabNeutralRestIcon = Color(0xFFFF6900);

  /// Neutral hover background
  static const Color fabNeutralHoverBg = Color(0xFFF5F5F5);

  /// Neutral pressed background
  static const Color fabNeutralPressedBg = Color(0xFFE8E8E8);

  /// Neutral disabled background
  static const Color fabNeutralDisabledBg = Color(0xFFD0D0D0);

  /// Neutral disabled icon color
  static const Color fabNeutralDisabledIcon = Color(0xFFB0B0B0);

  // ==========================================================================
  // DARK MODE COLORS
  // ==========================================================================

  // --- PRIMARY DARK (Brighter Blue Gradient) ---
  static const Color fabPrimaryDarkRestStart = Color(0xFF00B4FF);
  static const Color fabPrimaryDarkRestEnd = Color(0xFF00D4E5);
  static const Color fabPrimaryDarkHoverStart = Color(0xFF33C4FF);
  static const Color fabPrimaryDarkHoverEnd = Color(0xFF33E0F0);
  static const Color fabPrimaryDarkPressedStart = Color(0xFF0099DD);
  static const Color fabPrimaryDarkPressedEnd = Color(0xFF00B4C4);

  // --- SUCCESS DARK (Softer Green) ---
  static const Color fabSuccessDarkRest = Color(0xFF4CAF7E);
  static const Color fabSuccessDarkHover = Color(0xFF66C498);
  static const Color fabSuccessDarkPressed = Color(0xFF3D9068);

  // --- DANGER DARK (Lighter Red) ---
  static const Color fabDangerDarkRest = Color(0xFFFF6B75);
  static const Color fabDangerDarkHover = Color(0xFFFF8A92);
  static const Color fabDangerDarkPressed = Color(0xFFE55560);

  // --- ACCENT DARK (Lighter Orange) ---
  static const Color fabAccentDarkRest = Color(0xFFFFB84D);
  static const Color fabAccentDarkHover = Color(0xFFFFC970);
  static const Color fabAccentDarkPressed = Color(0xFFE5A643);

  // --- NEUTRAL DARK ---
  static const Color fabNeutralDarkRestBg = Color(0xFF2A2A2A);
  static const Color fabNeutralDarkRestIcon = Color(0xFFFFB84D);
  static const Color fabNeutralDarkHoverBg = Color(0xFF3A3A3A);
  static const Color fabNeutralDarkPressedBg = Color(0xFF1F1F1F);
  static const Color fabNeutralDarkDisabledBg = Color(0xFF404040);
  static const Color fabNeutralDarkDisabledIcon = Color(0xFF666666);

  // ==========================================================================
  // LEGACY ALIASES (backward compatibility)
  // ==========================================================================
  /// FAB Red - for delete/stop/pause actions
  static const Color fabRed = fabDangerRest;

  /// FAB Green - for add/plus actions
  static const Color fabGreen = fabSuccessRest;

  /// FAB Orange - for settings accent
  static const Color fabOrange = fabAccentRest;

  /// FAB Orange Dark - gradient end color
  static const Color fabOrangeDark = Color(0xFFF54900);

  /// FAB Blue - for primary action gradient start
  static const Color fabBlue = fabPrimaryRestStart;

  /// FAB Cyan - for primary action gradient end
  static const Color fabCyan = fabPrimaryRestEnd;
}

// =============================================================================
// FAB COLOR SCHEME
// =============================================================================
/// Complete FAB color configuration for a specific color category and mode.
class FABColorScheme {
  final Color restColor;
  final Color hoverColor;
  final Color pressedColor;
  final Color disabledColor;
  final Color? restEndColor; // For gradients
  final Color? hoverEndColor;
  final Color? pressedEndColor;
  final Color? disabledEndColor;
  final Color iconColor;
  final Color disabledIconColor;

  const FABColorScheme({
    required this.restColor,
    required this.hoverColor,
    required this.pressedColor,
    required this.disabledColor,
    this.restEndColor,
    this.hoverEndColor,
    this.pressedEndColor,
    this.disabledEndColor,
    this.iconColor = Colors.white,
    this.disabledIconColor = const Color(0xFFB0B0B0),
  });

  /// Check if this scheme uses a gradient
  bool get isGradient => restEndColor != null;

  /// Get gradient for rest state
  LinearGradient get restGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [restColor, restEndColor ?? restColor],
      );

  /// Get gradient for hover state
  LinearGradient get hoverGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [hoverColor, hoverEndColor ?? hoverColor],
      );

  /// Get gradient for pressed state
  LinearGradient get pressedGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [pressedColor, pressedEndColor ?? pressedColor],
      );

  /// Get gradient for disabled state
  LinearGradient get disabledGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [disabledColor, disabledEndColor ?? disabledColor],
      );
}

/// FAB color schemes for light and dark mode
abstract class FABColors {
  // ==========================================================================
  // LIGHT MODE SCHEMES
  // ==========================================================================

  /// Primary (blue gradient) - for main Record FAB
  static const FABColorScheme primary = FABColorScheme(
    restColor: ColorTokens.fabPrimaryRestStart,
    hoverColor: ColorTokens.fabPrimaryHoverStart,
    pressedColor: ColorTokens.fabPrimaryPressedStart,
    disabledColor: ColorTokens.fabPrimaryDisabledStart,
    restEndColor: ColorTokens.fabPrimaryRestEnd,
    hoverEndColor: ColorTokens.fabPrimaryHoverEnd,
    pressedEndColor: ColorTokens.fabPrimaryPressedEnd,
    disabledEndColor: ColorTokens.fabPrimaryDisabledEnd,
  );

  /// Success (green) - for Add/Plus FAB
  static const FABColorScheme success = FABColorScheme(
    restColor: ColorTokens.fabSuccessRest,
    hoverColor: ColorTokens.fabSuccessHover,
    pressedColor: ColorTokens.fabSuccessPressed,
    disabledColor: ColorTokens.fabSuccessDisabled,
  );

  /// Danger (red) - for Delete/Stop/Pause FAB
  static const FABColorScheme danger = FABColorScheme(
    restColor: ColorTokens.fabDangerRest,
    hoverColor: ColorTokens.fabDangerHover,
    pressedColor: ColorTokens.fabDangerPressed,
    disabledColor: ColorTokens.fabDangerDisabled,
  );

  /// Accent (orange) - for Settings FAB
  static const FABColorScheme accent = FABColorScheme(
    restColor: ColorTokens.fabAccentRest,
    hoverColor: ColorTokens.fabAccentHover,
    pressedColor: ColorTokens.fabAccentPressed,
    disabledColor: ColorTokens.fabAccentDisabled,
  );

  /// Neutral (white) - for Microphone FAB
  static const FABColorScheme neutral = FABColorScheme(
    restColor: ColorTokens.fabNeutralRestBg,
    hoverColor: ColorTokens.fabNeutralHoverBg,
    pressedColor: ColorTokens.fabNeutralPressedBg,
    disabledColor: ColorTokens.fabNeutralDisabledBg,
    iconColor: ColorTokens.fabNeutralRestIcon,
    disabledIconColor: ColorTokens.fabNeutralDisabledIcon,
  );

  // ==========================================================================
  // DARK MODE SCHEMES
  // ==========================================================================

  /// Primary dark mode
  static const FABColorScheme primaryDark = FABColorScheme(
    restColor: ColorTokens.fabPrimaryDarkRestStart,
    hoverColor: ColorTokens.fabPrimaryDarkHoverStart,
    pressedColor: ColorTokens.fabPrimaryDarkPressedStart,
    disabledColor: ColorTokens.fabPrimaryDisabledStart,
    restEndColor: ColorTokens.fabPrimaryDarkRestEnd,
    hoverEndColor: ColorTokens.fabPrimaryDarkHoverEnd,
    pressedEndColor: ColorTokens.fabPrimaryDarkPressedEnd,
    disabledEndColor: ColorTokens.fabPrimaryDisabledEnd,
  );

  /// Success dark mode
  static const FABColorScheme successDark = FABColorScheme(
    restColor: ColorTokens.fabSuccessDarkRest,
    hoverColor: ColorTokens.fabSuccessDarkHover,
    pressedColor: ColorTokens.fabSuccessDarkPressed,
    disabledColor: ColorTokens.fabSuccessDisabled,
  );

  /// Danger dark mode
  static const FABColorScheme dangerDark = FABColorScheme(
    restColor: ColorTokens.fabDangerDarkRest,
    hoverColor: ColorTokens.fabDangerDarkHover,
    pressedColor: ColorTokens.fabDangerDarkPressed,
    disabledColor: ColorTokens.fabDangerDisabled,
  );

  /// Accent dark mode
  static const FABColorScheme accentDark = FABColorScheme(
    restColor: ColorTokens.fabAccentDarkRest,
    hoverColor: ColorTokens.fabAccentDarkHover,
    pressedColor: ColorTokens.fabAccentDarkPressed,
    disabledColor: ColorTokens.fabAccentDisabled,
  );

  /// Neutral dark mode
  static const FABColorScheme neutralDark = FABColorScheme(
    restColor: ColorTokens.fabNeutralDarkRestBg,
    hoverColor: ColorTokens.fabNeutralDarkHoverBg,
    pressedColor: ColorTokens.fabNeutralDarkPressedBg,
    disabledColor: ColorTokens.fabNeutralDarkDisabledBg,
    iconColor: ColorTokens.fabNeutralDarkRestIcon,
    disabledIconColor: ColorTokens.fabNeutralDarkDisabledIcon,
  );

  /// Get scheme by color category and brightness
  static FABColorScheme getScheme(
      FABColorCategory category, Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    switch (category) {
      case FABColorCategory.primary:
        return isDark ? primaryDark : primary;
      case FABColorCategory.success:
        return isDark ? successDark : success;
      case FABColorCategory.danger:
        return isDark ? dangerDark : danger;
      case FABColorCategory.accent:
        return isDark ? accentDark : accent;
      case FABColorCategory.neutral:
        return isDark ? neutralDark : neutral;
    }
  }
}

/// FAB color categories
enum FABColorCategory {
  /// Primary (blue gradient) - Main action
  primary,

  /// Success (green) - Positive action
  success,

  /// Danger (red) - Destructive action
  danger,

  /// Accent (orange) - Utility/settings
  accent,

  /// Neutral (white/gray) - Toggle states
  neutral,
}

// =============================================================================
// COMPONENT SIZES
// =============================================================================
/// Standard component dimensions for consistent UI elements.
abstract class ComponentSizes {
  // ---------------------------------------------------------------------------
  // Buttons
  // ---------------------------------------------------------------------------
  /// Primary button height: 56pt
  static const double buttonHeightPrimary = 56.0;

  /// Secondary/smaller button height: 48pt
  static const double buttonHeightSecondary = 48.0;

  /// Compact button height: 40pt
  static const double buttonHeightCompact = 40.0;

  /// Minimum touch target size: 44pt (accessibility)
  static const double minTouchTarget = 44.0;

  // ---------------------------------------------------------------------------
  // Form Fields
  // ---------------------------------------------------------------------------
  /// Form field height: 48pt
  static const double formFieldHeight = 48.0;

  /// Text area minimum height: 120pt
  static const double textAreaMinHeight = 120.0;

  // ---------------------------------------------------------------------------
  // Icons
  // ---------------------------------------------------------------------------
  /// Small icon size: 24pt
  static const double iconSizeSmall = 24.0;

  /// Medium icon size: 32pt
  static const double iconSizeMedium = 32.0;

  /// Large icon size: 44pt (matches touch target)
  static const double iconSizeLarge = 44.0;

  // ---------------------------------------------------------------------------
  // Avatar / Profile Images
  // ---------------------------------------------------------------------------
  /// Small avatar: 32pt
  static const double avatarSmall = 32.0;

  /// Medium avatar: 48pt
  static const double avatarMedium = 48.0;

  /// Large avatar: 64pt
  static const double avatarLarge = 64.0;

  // ---------------------------------------------------------------------------
  // App Bar / Navigation
  // ---------------------------------------------------------------------------
  /// App bar height: 56pt
  static const double appBarHeight = 56.0;

  /// Bottom navigation height: 64pt
  static const double bottomNavHeight = 64.0;

  /// Tab bar height: 48pt
  static const double tabBarHeight = 48.0;

  // ---------------------------------------------------------------------------
  // FAB (Floating Action Button) Sizes
  // ---------------------------------------------------------------------------
  /// FAB Hero size: 120pt (primary action - Record button)
  static const double fabHero = 120.0;

  /// FAB Large size: 72pt (prominent secondary actions - Microphone)
  static const double fabLarge = 72.0;

  /// FAB Regular size: 64pt (standard secondary actions)
  static const double fabRegular = 64.0;

  /// FAB Small size: 48pt (tertiary actions)
  static const double fabSmall = 48.0;

  /// FAB icon size ratio (icon should be ~40% of FAB diameter)
  static const double fabIconRatio = 0.4;

  /// FAB padding (internal spacing around icon)
  static const double fabPadding = 4.0;

  // ---------------------------------------------------------------------------
  // FAB Icon Sizes (calculated from FAB sizes)
  // ---------------------------------------------------------------------------
  /// Icon size for Hero FAB (120px * 0.45 ≈ 54px)
  static const double fabIconHero = 54.0;

  /// Icon size for Large FAB (72px * 0.45 ≈ 32px)
  static const double fabIconLarge = 32.0;

  /// Icon size for Regular FAB (64px * 0.45 ≈ 28px)
  static const double fabIconRegular = 28.0;

  /// Icon size for Small FAB (48px * 0.45 ≈ 22px)
  static const double fabIconSmall = 22.0;

  /// Minimum padding from FAB edge to icon
  static const double fabIconMinPadding = 8.0;

  // ---------------------------------------------------------------------------
  // FAB Icon Stroke Specifications
  // ---------------------------------------------------------------------------
  /// Base stroke width for icons at 64px FAB size
  static const double fabIconStrokeBase = 2.0;

  /// Stroke width multiplier for Hero FAB (scales proportionally)
  static const double fabIconStrokeHeroMultiplier = 1.5;
}

// =============================================================================
// SHADOWS
// =============================================================================
/// Shadow tokens for elevation and depth effects.
abstract class ShadowTokens {
  /// Soft shadow effect
  /// Offset Y=16, blur=32, color=darkened accent, opacity=0.15
  static BoxShadow get softShadow => BoxShadow(
        color: ColorTokens.accentGreenDark.withOpacity(0.15),
        offset: const Offset(0, 16),
        blurRadius: 32,
        spreadRadius: 0,
      );

  /// Soft shadow as a list (for decoration)
  static List<BoxShadow> get softShadowList => [softShadow];

  /// Subtle shadow (lighter elevation)
  static BoxShadow get subtleShadow => BoxShadow(
        color: Colors.black.withOpacity(0.08),
        offset: const Offset(0, 4),
        blurRadius: 12,
        spreadRadius: 0,
      );

  static List<BoxShadow> get subtleShadowList => [subtleShadow];

  /// Medium shadow
  static BoxShadow get mediumShadow => BoxShadow(
        color: Colors.black.withOpacity(0.12),
        offset: const Offset(0, 8),
        blurRadius: 24,
        spreadRadius: 0,
      );

  static List<BoxShadow> get mediumShadowList => [mediumShadow];

  /// Strong shadow (high elevation)
  static BoxShadow get strongShadow => BoxShadow(
        color: Colors.black.withOpacity(0.20),
        offset: const Offset(0, 12),
        blurRadius: 40,
        spreadRadius: 0,
      );

  static List<BoxShadow> get strongShadowList => [strongShadow];

  /// Colored glow shadow (for buttons, cards with accent)
  static List<BoxShadow> coloredGlow({
    required Color color,
    double opacity = 0.25,
    double blurRadius = 24.0,
    Offset offset = const Offset(0, 8),
  }) {
    return [
      BoxShadow(
        color: color.withOpacity(opacity),
        offset: offset,
        blurRadius: blurRadius,
        spreadRadius: 0,
      ),
    ];
  }

  /// Primary accent glow
  static List<BoxShadow> get accentGlow => coloredGlow(
        color: ColorTokens.accentGreen,
        opacity: 0.30,
        blurRadius: 20,
        offset: const Offset(0, 6),
      );

  // ---------------------------------------------------------------------------
  // FAB Shadows (Floating Action Button) - 3-Level Elevation System
  // ---------------------------------------------------------------------------
  // Level 1: REST STATE (default floating appearance)
  // Level 2: HOVER STATE (elevated, more prominent)
  // Level 3: PRESSED STATE (compressed, minimal shadow)
  // ---------------------------------------------------------------------------

  // ==========================================================================
  // PRIMARY FAB SHADOWS (Hero - 120px)
  // ==========================================================================

  /// Primary FAB REST state shadows (Level 1)
  /// Dual-layer: soft near-shadow + deep far-shadow
  static List<BoxShadow> get fabPrimaryRest => [
        // Shadow 1: Near shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.20),
          offset: const Offset(0, 4),
          blurRadius: 12,
          spreadRadius: 0,
        ),
        // Shadow 2: Far shadow (depth)
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          offset: const Offset(0, 12),
          blurRadius: 28,
          spreadRadius: -4,
        ),
      ];

  /// Primary FAB HOVER state shadows (Level 2)
  /// Elevated with larger blur and deeper offset
  static List<BoxShadow> get fabPrimaryHover => [
        // Shadow 1: Enhanced near shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.25),
          offset: const Offset(0, 8),
          blurRadius: 20,
          spreadRadius: 0,
        ),
        // Shadow 2: Enhanced far shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.20),
          offset: const Offset(0, 16),
          blurRadius: 40,
          spreadRadius: -4,
        ),
      ];

  /// Primary FAB PRESSED state shadows (Level 3)
  /// Compressed with minimal shadow (pressed into surface)
  static List<BoxShadow> get fabPrimaryPressed => [
        // Shadow 1: Minimal near shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.10),
          offset: const Offset(0, 2),
          blurRadius: 6,
          spreadRadius: 0,
        ),
        // Shadow 2: Minimal far shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          offset: const Offset(0, 4),
          blurRadius: 12,
          spreadRadius: -2,
        ),
      ];

  // ==========================================================================
  // SECONDARY FAB SHADOWS (Large/Regular - 64-72px)
  // ==========================================================================

  /// Secondary FAB REST state shadows (Level 1)
  static List<BoxShadow> get fabSecondaryRest => [
        // Shadow 1: Near shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          offset: const Offset(0, 2),
          blurRadius: 8,
          spreadRadius: 0,
        ),
        // Shadow 2: Far shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.10),
          offset: const Offset(0, 8),
          blurRadius: 16,
          spreadRadius: -2,
        ),
      ];

  /// Secondary FAB HOVER state shadows (Level 2)
  static List<BoxShadow> get fabSecondaryHover => [
        // Shadow 1: Enhanced near shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.20),
          offset: const Offset(0, 4),
          blurRadius: 12,
          spreadRadius: 0,
        ),
        // Shadow 2: Enhanced far shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          offset: const Offset(0, 12),
          blurRadius: 24,
          spreadRadius: -2,
        ),
      ];

  /// Secondary FAB PRESSED state shadows (Level 3)
  static List<BoxShadow> get fabSecondaryPressed => [
        // Shadow 1: Minimal near shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          offset: const Offset(0, 1),
          blurRadius: 4,
          spreadRadius: 0,
        ),
        // Shadow 2: Minimal far shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          offset: const Offset(0, 3),
          blurRadius: 8,
          spreadRadius: -1,
        ),
      ];

  // ==========================================================================
  // SMALL/TERTIARY FAB SHADOWS (48px)
  // ==========================================================================

  /// Small FAB REST state shadows
  static List<BoxShadow> get fabSmallRest => [
        BoxShadow(
          color: Colors.black.withOpacity(0.12),
          offset: const Offset(0, 2),
          blurRadius: 6,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          offset: const Offset(0, 6),
          blurRadius: 12,
          spreadRadius: -1,
        ),
      ];

  /// Small FAB HOVER state shadows
  static List<BoxShadow> get fabSmallHover => [
        BoxShadow(
          color: Colors.black.withOpacity(0.16),
          offset: const Offset(0, 3),
          blurRadius: 10,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.12),
          offset: const Offset(0, 10),
          blurRadius: 20,
          spreadRadius: -1,
        ),
      ];

  /// Small FAB PRESSED state shadows
  static List<BoxShadow> get fabSmallPressed => [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          offset: const Offset(0, 1),
          blurRadius: 3,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          offset: const Offset(0, 2),
          blurRadius: 6,
          spreadRadius: -1,
        ),
      ];

  // ==========================================================================
  // LEGACY SHADOW GETTERS (for backward compatibility)
  // ==========================================================================

  /// FAB Small shadow (alias for fabSmallRest)
  static List<BoxShadow> get fabShadowSmall => fabSmallRest;

  /// FAB Regular shadow (alias for fabSecondaryRest)
  static List<BoxShadow> get fabShadowRegular => fabSecondaryRest;

  /// FAB Large shadow (alias for fabSecondaryRest)
  static List<BoxShadow> get fabShadowLarge => fabSecondaryRest;

  /// FAB Hero shadow (alias for fabPrimaryRest)
  static List<BoxShadow> get fabShadowHero => fabPrimaryRest;

  /// FAB hover shadow enhancement (legacy method)
  static List<BoxShadow> fabShadowHover(List<BoxShadow> baseShadow) {
    // Determine if primary or secondary based on shadow characteristics
    if (baseShadow == fabPrimaryRest || baseShadow == fabShadowHero) {
      return fabPrimaryHover;
    } else if (baseShadow == fabSmallRest || baseShadow == fabShadowSmall) {
      return fabSmallHover;
    }
    return fabSecondaryHover;
  }

  /// FAB pressed shadow reduction (legacy method)
  static List<BoxShadow> fabShadowPressed(List<BoxShadow> baseShadow) {
    // Determine if primary or secondary based on shadow characteristics
    if (baseShadow == fabPrimaryRest || baseShadow == fabShadowHero) {
      return fabPrimaryPressed;
    } else if (baseShadow == fabSmallRest || baseShadow == fabShadowSmall) {
      return fabSmallPressed;
    }
    return fabSecondaryPressed;
  }

  // ==========================================================================
  // FAB TRANSFORM VALUES (for scale and translation)
  // ==========================================================================

  /// Primary FAB hover scale factor
  static const double fabPrimaryHoverScale = 1.08;

  /// Primary FAB pressed scale factor
  static const double fabPrimaryPressedScale = 0.96;

  /// Primary FAB hover Y translation (moves up)
  static const double fabPrimaryHoverTranslateY = -2.0;

  /// Primary FAB pressed Y translation (moves down)
  static const double fabPrimaryPressedTranslateY = 4.0;

  /// Secondary FAB hover scale factor
  static const double fabSecondaryHoverScale = 1.06;

  /// Secondary FAB pressed scale factor
  static const double fabSecondaryPressedScale = 0.94;

  /// Secondary FAB hover Y translation
  static const double fabSecondaryHoverTranslateY = -1.0;

  /// Secondary FAB pressed Y translation
  static const double fabSecondaryPressedTranslateY = 2.0;
}

// =============================================================================
// BORDER RADIUS
// =============================================================================
/// Border radius tokens for consistent corner rounding.
abstract class RadiusTokens {
  // ---------------------------------------------------------------------------
  // Raw Values
  // ---------------------------------------------------------------------------
  /// Sharp corners: 0pt
  static const double sharp = 0.0;

  /// Secondary/subtle corners: 4pt
  static const double small = 4.0;

  /// Main elements: 8pt
  static const double medium = 8.0;

  /// Large elements: 12pt
  static const double large = 12.0;

  /// Extra large: 16pt
  static const double extraLarge = 16.0;

  /// Full round (for pills, circular): 999pt
  static const double full = 999.0;

  // ---------------------------------------------------------------------------
  // BorderRadius Shortcuts
  // ---------------------------------------------------------------------------
  /// Sharp BorderRadius
  static const BorderRadius allSharp = BorderRadius.zero;

  /// Small BorderRadius (4pt)
  static const BorderRadius allSmall = BorderRadius.all(Radius.circular(small));

  /// Medium BorderRadius (8pt) - main elements
  static const BorderRadius allMedium =
      BorderRadius.all(Radius.circular(medium));

  /// Large BorderRadius (12pt)
  static const BorderRadius allLarge = BorderRadius.all(Radius.circular(large));

  /// Extra Large BorderRadius (16pt)
  static const BorderRadius allExtraLarge =
      BorderRadius.all(Radius.circular(extraLarge));

  /// Full round BorderRadius (pill shape)
  static const BorderRadius allFull = BorderRadius.all(Radius.circular(full));

  // ---------------------------------------------------------------------------
  // Top-only BorderRadius (for cards, sheets)
  // ---------------------------------------------------------------------------
  static const BorderRadius topMedium = BorderRadius.only(
    topLeft: Radius.circular(medium),
    topRight: Radius.circular(medium),
  );

  static const BorderRadius topLarge = BorderRadius.only(
    topLeft: Radius.circular(large),
    topRight: Radius.circular(large),
  );

  static const BorderRadius topExtraLarge = BorderRadius.only(
    topLeft: Radius.circular(extraLarge),
    topRight: Radius.circular(extraLarge),
  );
}

// =============================================================================
// ANIMATION DURATIONS
// =============================================================================
/// Animation duration tokens for consistent motion.
abstract class DurationTokens {
  /// Instant - for micro-interactions: 100ms
  static const Duration instant = Duration(milliseconds: 100);

  /// Fast - for quick feedback: 150ms
  static const Duration fast = Duration(milliseconds: 150);

  /// Normal - standard animations: 250ms
  static const Duration normal = Duration(milliseconds: 250);

  /// Slow - for complex animations: 350ms
  static const Duration slow = Duration(milliseconds: 350);

  /// Very slow - for page transitions: 500ms
  static const Duration verySlow = Duration(milliseconds: 500);
}

// =============================================================================
// ANIMATION CURVES
// =============================================================================
/// Animation curve tokens for consistent easing.
abstract class CurveTokens {
  /// Standard easing - for most animations
  static const Curve standard = Curves.easeInOut;

  /// Decelerate - for entering elements
  static const Curve decelerate = Curves.easeOut;

  /// Accelerate - for exiting elements
  static const Curve accelerate = Curves.easeIn;

  /// Bounce - for playful interactions
  static const Curve bounce = Curves.elasticOut;

  /// Sharp - for quick, snappy animations
  static const Curve sharp = Curves.easeOutCubic;

  // ---------------------------------------------------------------------------
  // FAB-Specific Curves (Material Design)
  // ---------------------------------------------------------------------------

  /// FAB press curve - Material deceleration for pressing down
  static const Curve fabPress = Cubic(0.4, 0.0, 0.2, 1.0);

  /// FAB hover curve - ease-out for smooth hover effect
  static const Curve fabHover = Cubic(0.0, 0.0, 0.2, 1.0);

  /// FAB ripple curve - linear spread with opacity ease-out
  static const Curve fabRipple = Curves.easeOut;
}

// =============================================================================
// FAB ANIMATION CONFIGURATION
// =============================================================================
/// Animation configuration specifically for FAB interactions.
abstract class FABAnimationConfig {
  // ---------------------------------------------------------------------------
  // Durations
  // ---------------------------------------------------------------------------

  /// Press down animation: quick feedback (100ms)
  static const Duration pressDuration = Duration(milliseconds: 100);

  /// Hover animation: smooth, noticeable (300ms)
  static const Duration hoverDuration = Duration(milliseconds: 300);

  /// Ripple effect: medium, playful (400ms)
  static const Duration rippleDuration = Duration(milliseconds: 400);

  /// Disable animation: quick, clear (200ms)
  static const Duration disableDuration = Duration(milliseconds: 200);

  /// Long press threshold (500ms)
  static const Duration longPressThreshold = Duration(milliseconds: 500);

  /// Click debounce: prevent double-clicks (300ms)
  static const Duration clickDebounce = Duration(milliseconds: 300);

  // ---------------------------------------------------------------------------
  // Scale Values
  // ---------------------------------------------------------------------------

  /// Normal state scale
  static const double scaleNormal = 1.0;

  /// Hero FAB hover scale (+8%)
  static const double scaleHeroHover = 1.08;

  /// Hero FAB pressed scale (-4%)
  static const double scaleHeroPressed = 0.96;

  /// Secondary FAB hover scale (+6%)
  static const double scaleSecondaryHover = 1.06;

  /// Secondary FAB pressed scale (-6%)
  static const double scaleSecondaryPressed = 0.94;

  // ---------------------------------------------------------------------------
  // Translation Values (Y-axis for floating effect)
  // ---------------------------------------------------------------------------

  /// Hero FAB hover lift (moves up 2px)
  static const double translateHeroHover = -2.0;

  /// Hero FAB pressed push (moves down 4px)
  static const double translateHeroPressed = 4.0;

  /// Secondary FAB hover lift
  static const double translateSecondaryHover = -1.0;

  /// Secondary FAB pressed push
  static const double translateSecondaryPressed = 2.0;

  // ---------------------------------------------------------------------------
  // Ripple Effect
  // ---------------------------------------------------------------------------

  /// Ripple starting scale (fraction of FAB radius)
  static const double rippleStartScale = 0.0;

  /// Ripple ending scale (covers entire FAB)
  static const double rippleEndScale = 1.0;

  /// Ripple color overlay opacity
  static const double rippleOpacity = 0.20;

  /// Ripple fade end opacity
  static const double rippleFadeOpacity = 0.0;

  // ---------------------------------------------------------------------------
  // Disabled State
  // ---------------------------------------------------------------------------

  /// Disabled opacity
  static const double disabledOpacity = 0.60;

  /// Normal opacity
  static const double normalOpacity = 1.0;

  // ---------------------------------------------------------------------------
  // Long Press
  // ---------------------------------------------------------------------------

  /// Icon brightness increase on long press
  static const double longPressIconBrightness = 1.1;

  /// Number of shadow pulses on long press
  static const int longPressPulseCount = 2;

  // ---------------------------------------------------------------------------
  // Haptic Feedback
  // ---------------------------------------------------------------------------

  /// Haptic vibration duration in milliseconds
  static const int hapticDurationMs = 25;
}

// =============================================================================
// FAB ACCESSIBILITY CONFIGURATION
// =============================================================================
/// Accessibility configuration for FABs following WCAG AA/AAA guidelines.
abstract class FABAccessibilityConfig {
  // ---------------------------------------------------------------------------
  // Focus Ring
  // ---------------------------------------------------------------------------

  /// Focus ring width (3px for clear visibility)
  static const double focusRingWidth = 3.0;

  /// Focus ring offset from FAB edge (4px gap)
  static const double focusRingOffset = 4.0;

  /// Focus ring color (accent color, high contrast)
  static const Color focusRingColor = Color(0xFF00B4FF);

  /// Focus ring color for dark mode
  static const Color focusRingColorDark = Color(0xFF66D4FF);

  /// Focus ring opacity
  static const double focusRingOpacity = 1.0;

  // ---------------------------------------------------------------------------
  // Touch Target Size (WCAG AAA: 44×44px minimum)
  // ---------------------------------------------------------------------------

  /// Minimum touch target size
  static const double minTouchTarget = 44.0;

  /// Minimum spacing between FABs (prevent accidental touches)
  static const double minFABSpacing = 8.0;

  // ---------------------------------------------------------------------------
  // Contrast-Fixed Colors (WCAG AA: 4.5:1 minimum)
  // ---------------------------------------------------------------------------
  // These colors are adjusted to meet contrast requirements with white icons

  /// Blue FAB - darkened for 4.5:1 contrast with white
  /// Original: #0099FF (3.5:1) → Fixed: #0077CC (4.8:1)
  static const Color blueDarkened = Color(0xFF0077CC);

  /// Red FAB - darkened for 4.5:1 contrast with white
  /// Original: #FB2C36 (4.1:1) → Fixed: #D42430 (5.2:1)
  static const Color redDarkened = Color(0xFFD42430);

  /// For gradients: use slightly darkened end colors
  static const Color cyanDarkened = Color(0xFF00B4C4);

  // ---------------------------------------------------------------------------
  // High Contrast Colors (for accessibility mode)
  // ---------------------------------------------------------------------------

  /// High contrast icon color (pure white)
  static const Color iconHighContrast = Color(0xFFFFFFFF);

  /// High contrast border for outlined FABs
  static const Color borderHighContrast = Color(0xFF000000);

  /// High contrast background for light mode
  static const Color bgHighContrastLight = Color(0xFFFFFFFF);

  /// High contrast background for dark mode
  static const Color bgHighContrastDark = Color(0xFF000000);

  // ---------------------------------------------------------------------------
  // Reduced Motion
  // ---------------------------------------------------------------------------

  /// Reduced animation duration (for vestibular sensitivity)
  static const Duration reducedMotionDuration = Duration(milliseconds: 100);

  /// Whether to disable ripple in reduced motion mode
  static const bool disableRippleOnReducedMotion = true;

  /// Whether to disable scale transforms in reduced motion mode
  static const bool disableScaleOnReducedMotion = true;

  /// Whether to keep shadow changes (non-motion, acceptable)
  static const bool keepShadowChanges = true;

  // ---------------------------------------------------------------------------
  // Screen Reader Labels (examples)
  // ---------------------------------------------------------------------------

  /// Default labels - used as fallbacks if semanticLabel not provided
  static const String labelRecord = 'Start Recording';
  static const String labelStop = 'Stop Recording';
  static const String labelPause = 'Pause Recording';
  static const String labelResume = 'Resume Recording';
  static const String labelAdd = 'Add New Item';
  static const String labelSettings = 'Open Settings';
  static const String labelMicOn = 'Microphone Enabled, tap to mute';
  static const String labelMicOff = 'Microphone Disabled, tap to enable';

  // ---------------------------------------------------------------------------
  // Keyboard Navigation
  // ---------------------------------------------------------------------------

  /// Whether FABs should be focusable via Tab key
  static const bool enableTabFocus = true;

  /// Whether Enter/Space keys activate the FAB
  static const bool enableKeyboardActivation = true;
}

// =============================================================================
// FAB FOCUS DECORATION
// =============================================================================
/// Generates focus ring decoration for FABs.
class FABFocusDecoration {
  /// Create focus ring BoxDecoration for a FAB
  static BoxDecoration focusRing({
    required double fabDiameter,
    Color? ringColor,
    bool isDarkMode = false,
  }) {
    final Color color = ringColor ??
        (isDarkMode
            ? FABAccessibilityConfig.focusRingColorDark
            : FABAccessibilityConfig.focusRingColor);

    return BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(
        color: color.withOpacity(FABAccessibilityConfig.focusRingOpacity),
        width: FABAccessibilityConfig.focusRingWidth,
      ),
    );
  }

  /// Calculate focus ring size (FAB diameter + offset + ring width)
  static double focusRingSize(double fabDiameter) {
    return fabDiameter +
        (FABAccessibilityConfig.focusRingOffset * 2) +
        (FABAccessibilityConfig.focusRingWidth * 2);
  }
}
