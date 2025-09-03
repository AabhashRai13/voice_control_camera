import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voice_control_camera/features/camera/blocs/recording_bloc/recording_bloc.dart';
import 'package:voice_control_camera/features/camera/data/camera_service.dart';
import 'package:voice_control_camera/features/camera/data/share_service.dart';
import 'package:voice_control_camera/features/camera/data/speech_service.dart';
import 'package:voice_control_camera/features/camera/presentation/views/camera_views.dart';
import 'package:voice_control_camera/features/permissions/bloc/permission_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final camera = CameraService();
  final speech = SpeechService();
  final share = ShareService();
  runApp(MyApp(camera: camera, speech: speech, share: share));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.camera,
    required this.speech,
    required this.share,
  });
  final CameraService camera;
  final SpeechService speech;
  final ShareService share;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: camera),
        RepositoryProvider.value(value: speech),
        RepositoryProvider.value(value: share),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => PermissionBloc()),
          BlocProvider(
            create: (_) =>
                RecordingBloc(camera: camera, speech: speech, share: share),
          ),
        ],
        child: MaterialApp(
          title: 'Hands‑Free Cam',
          theme: ThemeData(colorSchemeSeed: Colors.red, useMaterial3: true),
          home: const CameraPage(),
        ),
      ),
    );
  }
}
