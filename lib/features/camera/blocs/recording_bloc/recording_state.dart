part of 'recording_bloc.dart';

enum RecPhase { idle, listening, recording, sharing }

class RecordingState extends Equatable {
  final RecPhase phase;
  final String? lastVideoPath;

  final bool cameraReady;

  const RecordingState({
    this.phase = RecPhase.idle,
    this.lastVideoPath,
    this.cameraReady = false,
  });

  RecordingState copyWith({
    RecPhase? phase,
    String? lastVideoPath,
    String? status,
    bool? cameraReady,
  }) => RecordingState(
    phase: phase ?? this.phase,
    lastVideoPath: lastVideoPath ?? this.lastVideoPath,
 
    cameraReady: cameraReady ?? this.cameraReady,
  );

  @override
  List<Object?> get props => [phase, lastVideoPath, cameraReady];
}
