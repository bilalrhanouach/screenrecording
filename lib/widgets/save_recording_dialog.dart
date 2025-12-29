import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_theme.dart';

class SaveRecordingDialog extends StatefulWidget {
  final String initialName;
  final Function(String) onSave;
  final VoidCallback onDiscard;
  final VoidCallback onCancel;

  const SaveRecordingDialog({
    Key? key,
    required this.initialName,
    required this.onSave,
    required this.onDiscard,
    required this.onCancel,
  }) : super(key: key);

  @override
  State<SaveRecordingDialog> createState() => _SaveRecordingDialogState();
}

class _SaveRecordingDialogState extends State<SaveRecordingDialog>
    with SingleTickerProviderStateMixin {
  late TextEditingController _controller;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  final FocusNode _focusNode = FocusNode();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);

    // Select all text by default
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: widget.initialName.length,
    );

    // Setup Animation
    // Check for Reduced Motion setting
    // We can check typically via MediaQuery, but for simplicity in init:

    // If we want to support it properly, we should wrap in build.
    // For now standard animation as requested:
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();

    // Auto-focus after a slight delay to ensure dialog rendering
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _animationController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _validateAndSave() {
    String name = _controller.text.trim();
    if (name.isEmpty) {
      setState(() => _errorText = "Name cannot be empty");
      return;
    }

    if (name.length > 40) {
      setState(() => _errorText = "Name too long (max 40)");
      return;
    }

    // Sanitize
    // Removing forbidden characters: / \ : * ? " < > |
    final invalidChars = RegExp(r'[\\/:*?"<>|]');
    if (invalidChars.hasMatch(name)) {
      // Auto-fix or show error? Reqs say "sanitize... by removing or replacing".
      // Real-time validation requested: "The input must be validated in real-time".
      // So we should probably do this in onChanged or just fix it here.
      // Let's safe-fix it here if user bypassed real-time?
      // Or better, handle it in onChanged.
    }

    // Proceed to save
    widget.onSave(name);
  }

  @override
  Widget build(BuildContext context) {
    // Media Query for reduced motion check
    final bool reducedMotion = MediaQuery.of(context).accessibleNavigation;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Transform.scale(
            scale: reducedMotion ? 1.0 : _scaleAnimation.value,
            child: Dialog(
              backgroundColor: AppColors.cardSurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: Colors.white.withOpacity(0.1)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Title
                    Semantics(
                      header: true,
                      child: const Text(
                        "Save recording",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Helper Message
                    Text(
                      "Enter a name for your new recording.",
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),

                    // Text Field
                    TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.black.withOpacity(0.3),
                        labelText: "Recording name",
                        labelStyle: TextStyle(color: Colors.grey[500]),
                        errorText: _errorText,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: AppColors.primary, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 16),
                      ),
                      onChanged: (value) {
                        setState(() {
                          // Real-time sanitization
                          String sanitized =
                              value.replaceAll(RegExp(r'[\\/:*?"<>|]'), '-');
                          if (sanitized != value) {
                            _controller.value = TextEditingValue(
                              text: sanitized,
                              selection: TextSelection.collapsed(
                                  offset: sanitized.length),
                            );
                          }
                          _errorText = null;
                        });
                      },
                      onSubmitted: (_) => _validateAndSave(),
                    ),
                    const SizedBox(height: 32),

                    // Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Discard (Destructive)
                        TextButton(
                          onPressed: widget.onDiscard,
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.redAccent,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                          ),
                          child: const Text("Discard"),
                        ),

                        // Right side actions
                        Row(
                          children: [
                            TextButton(
                              onPressed: widget.onCancel,
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                              ),
                              child: const Text("Cancel"),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: _validateAndSave,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.black,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 12),
                              ),
                              child: const Text("Save",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
