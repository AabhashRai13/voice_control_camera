import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voice_control_camera/features/camera/data/camera_service.dart';
import 'package:voice_control_camera/features/camera/data/share_service.dart';
import 'package:voice_control_camera/features/camera/data/speech_service.dart';
import 'package:equatable/equatable.dart';

part 'recording_event.dart';
part 'recording_state.dart';

class RecordingBloc extends Bloc<RecordingEvent, RecordingState> {
  final CameraService camera;
  final SpeechService speech;
  final ShareService share;

  RecordingBloc({
    required this.camera,
    required this.speech,
    required this.share,
  }) : super(const RecordingState()) {
    on<InitializeRequested>(_onInit);
    on<StartRecordingRequested>(_onStart);
    on<StopRecordingRequested>(_onStop);
    on<ShareRequested>(_onShare);
    on<SpeechHeard>(_onSpeech);
  }
  Future<void> _onInit(
    InitializeRequested e,
    Emitter<RecordingState> emit,
  ) async {
    await camera.initialize();
    await speech.initialize(
      onStatus: (s) {
        // auto-restart listening if needed
        if (state.phase == RecPhase.listening && s == 'notListening') {
          speech.startListening((text) => add(SpeechHeard(text)));
        }
      },
    );

    emit(
      state.copyWith(
        phase: RecPhase.listening,
        status: 'Listening for voice…',
        cameraReady: true,
      ),
    );

    speech.startListening((text) => add(SpeechHeard(text)));
  }

  Future<void> _onStart(
    StartRecordingRequested e,
    Emitter<RecordingState> emit,
  ) async {
    await speech.stopListening();
    await camera.startRecording();
    emit(
      state.copyWith(
        phase: RecPhase.recording,
        status: 'Recording (no audio)…',
      ),
    );
    // resume ASR while recording (mic is free because enableAudio:false)
    speech.startListening((text) => add(SpeechHeard(text)));
  }

  Future<void> _onStop(
    StopRecordingRequested e,
    Emitter<RecordingState> emit,
  ) async {
    await speech.stopListening();
    final path = await camera.stopRecording();
    emit(
      state.copyWith(
        phase: RecPhase.listening,
        status: 'Saved${path != null ? '' : ' (no file)'}',
        lastVideoPath: path ?? state.lastVideoPath,
      ),
    );
    speech.startListening((text) => add(SpeechHeard(text)));
  }

  Future<void> _onShare(ShareRequested e, Emitter<RecordingState> emit) async {
    final p = state.lastVideoPath;
    if (p == null) return;
    emit(state.copyWith(phase: RecPhase.sharing, status: 'Sharing…'));
    await share.shareVideo(p);
    emit(
      state.copyWith(phase: RecPhase.listening, status: 'Listening for voice…'),
    );
  }

  Future<void> _onSpeech(SpeechHeard e, Emitter<RecordingState> emit) async {
    final t = e.text;
    switch (state.phase) {
      case RecPhase.listening:
        if (t.contains('start') || t.contains('record')) {
          add(StartRecordingRequested());
        }
        if (t.contains('share')) add(ShareRequested());
        break;
      case RecPhase.recording:
        if (t.contains('stop')) add(StopRecordingRequested());
        break;
      case RecPhase.sharing:
      case RecPhase.idle:
        break;
    }
  }
}
