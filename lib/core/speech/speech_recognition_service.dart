import 'dart:async';

import 'package:ai_operator_app/core/speech/speech_event.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_to_text.dart';

/// Wraps the device speech engine. It knows nothing about text fields or UI.
///
/// The engine is shared, so only one session exists at a time: calling
/// [listen] ends the previous session (its stream closes without an event).
class SpeechRecognitionService {
  SpeechRecognitionService({SpeechToText? engine}) : _engine = engine ?? SpeechToText();

  static final SpeechRecognitionService instance = SpeechRecognitionService();

  final SpeechToText _engine;

  StreamController<SpeechEvent>? _session;
  bool _engineStarted = false;
  Future<bool>? _initialization;
  Future<void> _pendingStop = Future<void>.value();

  /// Starts a session. The session begins when the returned stream is listened
  /// to and ends when it is cancelled, [stop] is called, or the engine stops.
  Stream<SpeechEvent> listen() {
    _endSession();

    final session = StreamController<SpeechEvent>();
    session.onListen = () => unawaited(_begin(session));
    session.onCancel = () {
      if (identical(_session, session)) {
        _endSession();
      }
    };
    _session = session;
    return session.stream;
  }

  /// Ends the current session. Listeners receive [SpeechStopped].
  Future<void> stop() async {
    _endSession(const SpeechStopped());
    await _pendingStop;
  }

  Future<void> _begin(StreamController<SpeechEvent> session) async {
    await _pendingStop;
    final failure = await _prepare();
    if (!identical(_session, session)) {
      return;
    }
    if (failure != null) {
      _endSession(SpeechFailed(failure));
      return;
    }

    _engineStarted = true;
    session.add(const SpeechStarted());

    try {
      await _engine.listen(
        onResult: (result) {
          if (identical(_session, session)) {
            session.add(
              SpeechWords(
                result.recognizedWords,
                isFinal: result.finalResult,
              ),
            );
          }
        },
        listenOptions: SpeechListenOptions(
          listenFor: const Duration(seconds: 60),
          pauseFor: const Duration(milliseconds: 2500),
          partialResults: true,
          cancelOnError: true,
        ),
      );
    } catch (error) {
      _log('listen failed: $error');
      if (identical(_session, session)) {
        _endSession(const SpeechFailed(SpeechFailure.generic));
      }
    }
  }

  void _endSession([SpeechEvent? lastEvent]) {
    final session = _session;
    if (session == null) {
      return;
    }
    _session = null;
    _engineStarted = false;
    _pendingStop = _stopEngine();

    if (lastEvent != null) {
      session.add(lastEvent);
    }
    unawaited(session.close());
  }

  Future<void> _stopEngine() async {
    try {
      await _engine.stop();
    } catch (error) {
      _log('stop failed: $error');
    }
  }

  Future<SpeechFailure?> _prepare() async {
    if (!await _initialize()) {
      return SpeechFailure.unavailable;
    }
    if (await _engine.hasPermission) {
      return null;
    }

    final status = await Permission.microphone.request();
    if (status.isGranted && await _engine.hasPermission) {
      return null;
    }
    return SpeechFailure.permissionDenied;
  }

  Future<bool> _initialize() async {
    final pending = _initialization;
    if (pending != null) {
      return pending;
    }

    final attempt = _initializeEngine();
    _initialization = attempt;
    final available = await attempt;
    if (!available) {
      _initialization = null;
    }
    return available;
  }

  Future<bool> _initializeEngine() async {
    try {
      return await _engine.initialize(
        onStatus: _handleStatus,
        onError: _handleError,
      );
    } catch (error) {
      _log('initialize failed: $error');
      return false;
    }
  }

  void _handleStatus(String status) {
    _log('status: $status');
    final engineStopped = status == 'notListening' || status == 'done';
    if (engineStopped && _engineStarted) {
      _endSession(const SpeechStopped());
    }
  }

  void _handleError(SpeechRecognitionError error) {
    _log('error: ${error.errorMsg}');
    _endSession(SpeechFailed(_failureFor(error.errorMsg)));
  }

  SpeechFailure _failureFor(String errorMessage) {
    final message = errorMessage.toLowerCase();
    if (message.contains('network') ||
        message.contains('internet') ||
        message.contains('connection')) {
      return SpeechFailure.noConnection;
    }
    if (message.contains('no_match') || message.contains('speech_timeout')) {
      return SpeechFailure.noSpeechDetected;
    }
    return SpeechFailure.generic;
  }

  void _log(String message) {
    if (kDebugMode) {
      debugPrint('Speech recognition $message');
    }
  }
}
