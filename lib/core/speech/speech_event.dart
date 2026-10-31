/// Runtime-only events emitted by one speech session, in order:
/// [SpeechStarted], any number of [SpeechWords], then either
/// [SpeechStopped] or [SpeechFailed]. The stream closes after that.
sealed class SpeechEvent {
  const SpeechEvent();
}

final class SpeechStarted extends SpeechEvent {
  const SpeechStarted();
}

final class SpeechWords extends SpeechEvent {
  const SpeechWords(this.text, {required this.isFinal});

  final String text;
  final bool isFinal;
}

final class SpeechStopped extends SpeechEvent {
  const SpeechStopped();
}

final class SpeechFailed extends SpeechEvent {
  const SpeechFailed(this.failure);

  final SpeechFailure failure;
}

/// Why a speech session could not start or had to end.
enum SpeechFailure {
  unavailable,
  permissionDenied,
  noConnection,
  noSpeechDetected,
  generic,
}
