import 'package:flutter/material.dart';
import 'package:voice_control_camera/features/camera/blocs/recording_bloc/recording_bloc.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.state});
  final RecordingState state;

  @override
  Widget build(BuildContext context) {
    final isRec = state.phase == RecPhase.recording;
    return Chip(
      avatar: Icon(
        isRec ? Icons.fiber_manual_record : Icons.hearing,
        color: isRec ? Colors.red : null,
      ),
      label: Text(isRec ? 'Recording (no audio)' : 'Listening for voice…'),
    );
  }
}
