import 'dart:async';

import 'package:ai_operator_app/core/speech/speech_event.dart';
import 'package:ai_operator_app/core/speech/speech_recognition_service.dart';
import 'package:ai_operator_app/shared/components/app_snackbar.dart';
import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Connects one text field to a speech session: writes recognized words into
/// the field and reports the final message when the session stops normally.
class SpeechTextInputController {
  SpeechTextInputController({
    required this.textController,
    required this.onSpeechStopped,
    SpeechRecognitionService? service,
  }) : _service = service ?? SpeechRecognitionService.instance;

  final TextEditingController textController;
  final ValueChanged<String> onSpeechStopped;
  final SpeechRecognitionService _service;

  final ValueNotifier<bool> _isListening = ValueNotifier(false);
  StreamSubscription<SpeechEvent>? _subscription;
  String _textBeforeSession = '';

  ValueListenable<bool> get isListening => _isListening;

  void toggleListening(BuildContext context) {
    if (_subscription != null) {
      unawaited(_service.stop());
      return;
    }

    _textBeforeSession = _withTrailingSpace(textController.text);
    _subscription = _service.listen().listen(
      // Events arrive later; `context.mounted` is checked before it is used.
      // ignore: use_build_context_synchronously
      (event) => _handleEvent(context, event),
      onDone: _handleSessionClosed,
    );
  }

  void dispose() {
    unawaited(_subscription?.cancel());
    _subscription = null;
    _isListening.dispose();
  }

  void _handleEvent(BuildContext context, SpeechEvent event) {
    switch (event) {
      case SpeechStarted():
        _isListening.value = true;
      case SpeechWords(:final text):
        _showText(_textBeforeSession + text);
      case SpeechStopped():
        _submitText();
      case SpeechFailed(:final failure):
        if (context.mounted) {
          AppSnackBar.showMessage(context, _messageFor(failure));
        }
    }
  }

  void _handleSessionClosed() {
    _subscription = null;
    _isListening.value = false;
  }

  void _showText(String text) {
    textController.value = textController.value.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
      composing: TextRange.empty,
    );
  }

  void _submitText() {
    final message = textController.text.trim();
    if (message.isNotEmpty) {
      onSpeechStopped(message);
    }
  }

  String _withTrailingSpace(String text) {
    if (text.isEmpty || text.endsWith(' ')) {
      return text;
    }
    return '$text ';
  }

  String _messageFor(SpeechFailure failure) {
    return switch (failure) {
      SpeechFailure.unavailable => AppStrings.speechUnavailable,
      SpeechFailure.permissionDenied => AppStrings.speechPermissionDenied,
      SpeechFailure.noConnection => AppStrings.speechNoConnection,
      SpeechFailure.noSpeechDetected => AppStrings.speechNoSpeechDetected,
      SpeechFailure.generic => AppStrings.speechErrorGeneric,
    };
  }
}
