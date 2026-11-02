import 'package:ai_operator_app/shared/components/speech_mic_icon_button.dart';
import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/speech/speech_text_input_controller.dart';
import 'package:ai_operator_app/shared/theme/app_fonts.dart';
import 'package:ai_operator_app/shared/theme/app_colors.dart';
import 'package:ai_operator_app/shared/theme/app_sizes.dart';
import 'package:ai_operator_app/shared/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class MainAgentFloatingButtonTextField extends StatefulWidget {
  const MainAgentFloatingButtonTextField({
    required this.onSubmitted,
    required this.onClosed,
    super.key,
  });

  final ValueChanged<String> onSubmitted;
  final VoidCallback onClosed;

  @override
  State<MainAgentFloatingButtonTextField> createState() =>
      _MainAgentFloatingButtonTextFieldState();
}

class _MainAgentFloatingButtonTextFieldState
    extends State<MainAgentFloatingButtonTextField> {
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  late final SpeechTextInputController _speechInput;
  bool canSubmit = false;

  @override
  void initState() {
    super.initState();
    _speechInput = SpeechTextInputController(
      textController: _textController,
      onSpeechStopped: _submitRecognizedMessage,
    );
    _textController.addListener(_syncCanSubmit);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        FocusScope.of(context).requestFocus(_focusNode);
      }
    });
  }

  @override
  void dispose() {
    _textController.removeListener(_syncCanSubmit);
    _speechInput.dispose();
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _syncCanSubmit() {
    final newCanSubmit = _textController.text.trim().isNotEmpty;
    if (newCanSubmit != canSubmit) {
      setState(() {
        canSubmit = newCanSubmit;
      });
    }
  }

  void _submit() {
    widget.onSubmitted(_textController.text);
    widget.onClosed();
  }

  void _submitRecognizedMessage(String message) {
    if (!mounted) { return; }
    widget.onSubmitted(message);
    widget.onClosed();
  }

  @override
  Widget build(BuildContext context) {
    final fieldTextStyle = AppFonts.bodySmall.copyWith();
    final hintTextStyle = AppFonts.bodySmall.copyWith();

    final iconSize = AppSizes.iconMd;
    final iconPadding = AppSpacing.md;
    final iconButtonSize = iconSize + iconPadding;
    final iconButtonStyle = IconButton.styleFrom(
      minimumSize: Size(iconButtonSize, iconButtonSize),
      maximumSize: Size(iconButtonSize, iconButtonSize),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
    );

    final iconSlotConstraints = BoxConstraints(
      minWidth: iconButtonSize,
      maxWidth: iconButtonSize,
      minHeight: iconButtonSize,
      maxHeight: iconButtonSize,
    );

    final suffixActionsWidth = iconButtonSize * 2;

    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.6,
      child: TextField(
        controller: _textController,
        focusNode: _focusNode,
        style: fieldTextStyle,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          isDense: true,
          hintText: AppStrings.agentMessageHintSecondary,
          hintStyle: hintTextStyle,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          ),
          prefixIconConstraints: iconSlotConstraints,
          suffixIconConstraints: BoxConstraints(
            minWidth: suffixActionsWidth,
            maxWidth: suffixActionsWidth,
            minHeight: iconButtonSize,
            maxHeight: iconButtonSize,
          ),
          prefixIcon: IconButton(
            style: iconButtonStyle,
            onPressed: widget.onClosed,
            icon: Icon(Icons.close, size: iconSize),
          ),
          suffixIcon: ValueListenableBuilder<bool>(
            valueListenable: _speechInput.isListening,
            builder: (context, isListening, _) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SpeechMicIconButton(
                    isListening: isListening,
                    enabled: true,
                    iconSize: iconSize,
                    buttonStyle: iconButtonStyle,
                    onPressed: () => _speechInput.toggleListening(context),
                  ),
                  IconButton(
                    style: iconButtonStyle,
                    onPressed: canSubmit ? _submit : null,
                    icon: Icon(
                      Icons.send,
                      color: canSubmit
                          ? AppColors.primary
                          : AppColors.disabled,
                      size: iconSize,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
