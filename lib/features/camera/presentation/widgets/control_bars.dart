import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voice_control_camera/features/camera/blocs/recording_bloc/recording_bloc.dart';

class ControlsBar extends StatelessWidget {
  const ControlsBar({super.key, required this.state});
  final RecordingState state;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton.icon(
          onPressed: state.phase == RecPhase.recording
              ? null
              : () => context.read().add(StartRecordingRequested()),
          icon: const Icon(Icons.mic_none),
          label: const Text('Start'),
        ),
        ElevatedButton.icon(
          onPressed: state.phase == RecPhase.recording
              ? () => context.read().add(StopRecordingRequested())
              : null,
          icon: const Icon(Icons.stop),
          label: const Text('Stop'),
        ),
        ElevatedButton.icon(
          onPressed: state.lastVideoPath == null
              ? null
              : () => context.read().add(ShareRequested()),
          icon: const Icon(Icons.share),
          label: const Text('Share'),
        ),
      ],
    );
  }
}
