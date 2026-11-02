import 'package:ai_operator_app/shared/components/speech_mic_icon_button.dart';
import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/speech/speech_text_input_controller.dart';
import 'package:ai_operator_app/shared/theme/app_colors.dart';
import 'package:ai_operator_app/shared/theme/app_sizes.dart';
import 'package:ai_operator_app/shared/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class AgentChatInput extends StatefulWidget {
  const AgentChatInput({
    super.key,
    required this.onSend,
    required this.isLoading,
  });

  final void Function(String) onSend;
  final bool isLoading;

  @override
  State<AgentChatInput> createState() => _AgentChatInputState();
}

class _AgentChatInputState extends State<AgentChatInput> {
  final TextEditingController textController = TextEditingController();
  late final SpeechTextInputController _speechInput;

  @override
  void initState() {
    super.initState();
    _speechInput = SpeechTextInputController(
      textController: textController,
      onSpeechStopped: _sendRecognizedMessage,
    );
    textController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _speechInput.dispose();
    textController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final message = textController.text.trim();
    if (message.isEmpty || widget.isLoading) return;
    widget.onSend(message);
    textController.clear();
  }

  void _sendRecognizedMessage(String message) {
    if (widget.isLoading || !mounted) return;
    widget.onSend(message);
    textController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final inputEnabled = !widget.isLoading;
    final canSend = inputEnabled && textController.text.trim().isNotEmpty;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Divider(
          color: colorScheme.outline,
          height: AppSizes.borderWidth,
        ),
        Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          margin: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.lg,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.radiusSm),
          ),
          child: TextField(
            enabled: inputEnabled,
            controller: textController,
            decoration: InputDecoration(
              hintText: AppStrings.agentMessageHint,
              suffixIcon: ValueListenableBuilder<bool>(
                valueListenable: _speechInput.isListening,
                builder: (context, isListening, _) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SpeechMicIconButton(
                        isListening: isListening,
                        enabled: inputEnabled,
                        iconSize: AppSizes.iconMd,
                        onPressed: () => _speechInput.toggleListening(context),
                      ),
                      IconButton(
                        onPressed: canSend ? _sendMessage : null,
                        icon: Icon(
                          Icons.send,
                          color: canSend
                              ? colorScheme.primary
                              : AppColors.disabled,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
