import 'dart:developer';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voice_control_camera/features/camera/blocs/recording_bloc/recording_bloc.dart';
import 'package:voice_control_camera/features/camera/data/camera_service.dart';
import 'package:voice_control_camera/features/camera/presentation/widgets/control_bars.dart';
import 'package:voice_control_camera/features/camera/presentation/widgets/status_chip.dart';
import 'package:voice_control_camera/features/permissions/bloc/permission_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  @override
  void initState() {
    super.initState();
    context.read<PermissionBloc>().add(CheckPermissionsRequested());
    context.read<RecordingBloc>().add(InitializeRequested());
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<PermissionBloc, PermissionState>(
          listenWhen: (previous, current) => true,
          listener: (context, permState) {
            log('Permission State changed: $permState');
            if (permState is PermissionStatusChanged) {
              if (permState.camera != PermissionStatus.granted ||
                  permState.microphone != PermissionStatus.granted) {}
            } else if (permState is PermissionStatusChanged) {
              if (permState.camera == PermissionStatus.permanentlyDenied) {
                log(
                  'Camera permission permanently denied, opening app settings',
                );
                openAppSettings();
              } else if (permState.camera == PermissionStatus.denied) {
                log(
                  'Microphone permission permanently denied, opening app settings',
                );
                openAppSettings();
              }
            }
          },
        ),
      ],
      child: BlocBuilder<PermissionBloc, PermissionState>(
        builder: (context, permState) {
          // return BlocBuilder<RecordingBloc, RecordingState>(
          //   builder: (context, state) {
          //     final cam = context.read<CameraService>().controller;
          //     final initialized = cam?.value.isInitialized ?? false;
          //     return Scaffold(
          //       appBar: AppBar(title: const Text('Hands‑Free Cam')),
          //       body: !initialized
          //           ? const Center(child: CircularProgressIndicator())
          //           : Stack(
          //               children: [
          //                 CameraPreview(cam!),
          //                 Positioned(
          //                   top: 16,
          //                   left: 16,
          //                   child: StatusChip(state: state),
          //                 ),
          //                 Positioned(
          //                   left: 16,
          //                   right: 16,
          //                   bottom: 32,
          //                   child: ControlsBar(state: state),
          //                 ),
          //               ],
          //             ),
          //     );
          //   },
          // );
          return SizedBox();
        },
      ),
    );
  }
}
