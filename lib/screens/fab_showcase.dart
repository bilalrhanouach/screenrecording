import 'package:flutter/material.dart';
import '../core/design_tokens.dart';
import '../widgets/fab_button.dart';

/// A demonstration screen showcasing all FAB variants and sizes.
///
/// This screen displays the FAB hierarchy:
/// - Hero (120px) - Primary action
/// - Large (72px) - Prominent secondary
/// - Regular (64px) - Standard secondary
/// - Small (48px) - Tertiary
class FABShowcaseScreen extends StatefulWidget {
  const FABShowcaseScreen({super.key});

  @override
  State<FABShowcaseScreen> createState() => _FABShowcaseScreenState();
}

class _FABShowcaseScreenState extends State<FABShowcaseScreen> {
  bool _isMicActive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorTokens.backgroundDark,
      appBar: AppBar(
        backgroundColor: ColorTokens.surfaceDark,
        title: const Text(
          'FAB Showcase',
          style: TextStyle(color: ColorTokens.textPrimary),
        ),
        iconTheme: const IconThemeData(color: ColorTokens.textPrimary),
      ),
      body: SingleChildScrollView(
        padding: Spacing.all24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            _buildSectionHeader('FAB Hierarchy'),
            const SizedBox(height: Spacing.spacing8),
            Text(
              'Size hierarchy: Hero (120px) > Large (72px) > Regular (64px) > Small (48px)',
              style: TypographyTokens.bodySmallRegular.copyWith(
                color: ColorTokens.textSecondary,
              ),
            ),
            const SizedBox(height: Spacing.spacing32),

            // Size Comparison
            _buildSectionHeader('Size Comparison'),
            const SizedBox(height: Spacing.spacing16),
            _buildSizeComparisonRow(),
            const SizedBox(height: Spacing.spacing48),

            // Pre-built FAB Variants
            _buildSectionHeader('Pre-built FAB Variants'),
            const SizedBox(height: Spacing.spacing24),

            // Main Record FAB (Hero)
            _buildFABRow(
              label: 'Record FAB (Hero - 120px)',
              description: 'Primary action with blue gradient',
              fab: RecordFAB(
                onPressed: () => _showSnackBar('Record pressed'),
              ),
            ),

            // Microphone FAB (Large)
            _buildFABRow(
              label: 'Microphone FAB (Large - 72px)',
              description: 'Toggle state: tap to activate',
              fab: MicrophoneFAB(
                size: FABSize.large,
                isActive: _isMicActive,
                onPressed: () {
                  setState(() => _isMicActive = !_isMicActive);
                  _showSnackBar(
                      'Microphone ${_isMicActive ? 'enabled' : 'disabled'}');
                },
              ),
            ),

            // Stop FAB (Large)
            _buildFABRow(
              label: 'Stop FAB (Large - 72px)',
              description: 'For stopping recordings',
              fab: StopFAB(
                size: FABSize.large,
                onPressed: () => _showSnackBar('Stop pressed'),
              ),
            ),

            // Pause FAB (Regular)
            _buildFABRow(
              label: 'Pause FAB (Regular - 64px)',
              description: 'For pausing recordings',
              fab: PauseFAB(
                size: FABSize.regular,
                onPressed: () => _showSnackBar('Pause pressed'),
              ),
            ),

            // Add FAB (Regular)
            _buildFABRow(
              label: 'Add FAB (Regular - 64px)',
              description: 'For adding new items',
              fab: AddFAB(
                size: FABSize.regular,
                onPressed: () => _showSnackBar('Add pressed'),
              ),
            ),

            // Settings FAB (Small)
            _buildFABRow(
              label: 'Settings FAB (Small - 48px)',
              description: 'Outlined variant with orange border',
              fab: SettingsFAB(
                size: FABSize.small,
                onPressed: () => _showSnackBar('Settings pressed'),
              ),
            ),

            const SizedBox(height: Spacing.spacing48),

            // Custom FAB Examples
            _buildSectionHeader('Custom FAB Examples'),
            const SizedBox(height: Spacing.spacing24),

            // Custom Gradient FAB
            _buildFABRow(
              label: 'Custom Gradient FAB',
              description: 'Orange gradient variant',
              fab: FABButton(
                size: FABSize.large,
                variant: FABVariant.gradient,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    ColorTokens.fabOrange,
                    ColorTokens.fabOrangeDark,
                  ],
                ),
                icon: const Icon(Icons.camera_alt, color: Colors.white),
                onPressed: () => _showSnackBar('Camera pressed'),
                semanticLabel: 'Take screenshot',
              ),
            ),

            // Custom Filled FAB
            _buildFABRow(
              label: 'Custom Filled FAB',
              description: 'Purple filled variant',
              fab: FABButton(
                size: FABSize.regular,
                variant: FABVariant.filled,
                backgroundColor: ColorTokens.accentPurple,
                icon: const Icon(Icons.draw_rounded, color: Colors.white),
                onPressed: () => _showSnackBar('Draw pressed'),
                semanticLabel: 'Draw on screen',
              ),
            ),

            // Custom Outlined FAB
            _buildFABRow(
              label: 'Custom Outlined FAB',
              description: 'Teal outlined variant',
              fab: FABButton(
                size: FABSize.regular,
                variant: FABVariant.outlined,
                borderColor: ColorTokens.accentTeal,
                borderWidth: 2.0,
                icon: Icon(Icons.share, color: ColorTokens.accentTeal),
                onPressed: () => _showSnackBar('Share pressed'),
                semanticLabel: 'Share recording',
              ),
            ),

            const SizedBox(height: Spacing.spacing48),

            // Disabled States
            _buildSectionHeader('Disabled States'),
            const SizedBox(height: Spacing.spacing24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    StopFAB(
                      size: FABSize.regular,
                      isEnabled: false,
                    ),
                    const SizedBox(height: Spacing.spacing8),
                    Text(
                      'Disabled Stop',
                      style: TypographyTokens.labelRegular.copyWith(
                        color: ColorTokens.textSecondary,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    AddFAB(
                      size: FABSize.regular,
                      isEnabled: false,
                    ),
                    const SizedBox(height: Spacing.spacing8),
                    Text(
                      'Disabled Add',
                      style: TypographyTokens.labelRegular.copyWith(
                        color: ColorTokens.textSecondary,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    SettingsFAB(
                      size: FABSize.small,
                      isEnabled: false,
                    ),
                    const SizedBox(height: Spacing.spacing8),
                    Text(
                      'Disabled Settings',
                      style: TypographyTokens.labelRegular.copyWith(
                        color: ColorTokens.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: Spacing.spacing48),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TypographyTokens.titleBold.copyWith(
        color: ColorTokens.textPrimary,
      ),
    );
  }

  Widget _buildSizeComparisonRow() {
    return Container(
      padding: Spacing.all16,
      decoration: BoxDecoration(
        color: ColorTokens.surfaceDark,
        borderRadius: RadiusTokens.allLarge,
        border: Border.all(color: ColorTokens.borderDark),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _buildSizeLabel(
            size: FABSize.hero,
            label: 'Hero\n120px',
            color: ColorTokens.fabBlue,
          ),
          _buildSizeLabel(
            size: FABSize.large,
            label: 'Large\n72px',
            color: ColorTokens.fabRed,
          ),
          _buildSizeLabel(
            size: FABSize.regular,
            label: 'Regular\n64px',
            color: ColorTokens.fabGreen,
          ),
          _buildSizeLabel(
            size: FABSize.small,
            label: 'Small\n48px',
            color: ColorTokens.fabOrange,
          ),
        ],
      ),
    );
  }

  Widget _buildSizeLabel({
    required FABSize size,
    required String label,
    required Color color,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FABButton(
          size: size,
          variant: FABVariant.filled,
          backgroundColor: color,
          icon: Icon(Icons.circle, color: Colors.white.withOpacity(0.7)),
          onPressed: () {},
          semanticLabel: label,
        ),
        const SizedBox(height: Spacing.spacing8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TypographyTokens.labelMedium.copyWith(
            color: ColorTokens.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildFABRow({
    required String label,
    required String description,
    required Widget fab,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.spacing24),
      child: Container(
        padding: Spacing.all16,
        decoration: BoxDecoration(
          color: ColorTokens.surfaceDark,
          borderRadius: RadiusTokens.allLarge,
          border: Border.all(color: ColorTokens.borderDark),
        ),
        child: Row(
          children: [
            fab,
            const SizedBox(width: Spacing.spacing16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TypographyTokens.bodyMedium.copyWith(
                      color: ColorTokens.textPrimary,
                    ),
                  ),
                  const SizedBox(height: Spacing.spacing4),
                  Text(
                    description,
                    style: TypographyTokens.bodySmallRegular.copyWith(
                      color: ColorTokens.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        backgroundColor: ColorTokens.surfaceDark,
      ),
    );
  }
}
