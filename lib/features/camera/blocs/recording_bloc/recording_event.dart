part of 'recording_bloc.dart';
abstract class RecordingEvent extends Equatable {
  const RecordingEvent();
  @override
  List<Object?> get props => [];
}

class InitializeRequested extends RecordingEvent {}

class StartRecordingRequested extends RecordingEvent {}

class StopRecordingRequested extends RecordingEvent {}

class ShareRequested extends RecordingEvent {}

class SpeechHeard extends RecordingEvent {
  final String text;
  const SpeechHeard(this.text);
  @override
  List<Object?> get props => [text];
}

class PermissionsDenied extends RecordingEvent {}
