import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SpeechMicIconButton extends StatelessWidget {
  const SpeechMicIconButton({
    required this.isListening,
    required this.enabled,
    required this.onPressed,
    required this.iconSize,
    this.buttonStyle,
    super.key,
  });

  final bool isListening;
  final bool enabled;
  final VoidCallback? onPressed;
  final double iconSize;
  final ButtonStyle? buttonStyle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final iconColor = enabled ? colorScheme.primary : AppColors.disabled;

    return IconButton(
      style: buttonStyle,
      onPressed: enabled ? onPressed : null,
      tooltip: isListening ? AppStrings.speechListening : AppStrings.speechTapToSpeak,
      icon: Icon(
        isListening ? Icons.mic : Icons.mic_none_outlined,
        size: iconSize,
        color: iconColor,
      ),
    );
  }
}
