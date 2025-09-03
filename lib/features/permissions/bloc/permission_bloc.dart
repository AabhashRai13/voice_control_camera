import 'dart:developer';
import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:equatable/equatable.dart';

part 'permission_event.dart';
part 'permission_state.dart';

class PermissionBloc extends Bloc<PermissionEvent, PermissionState> {
  PermissionBloc() : super(const PermissionInitial()) {
    on<CheckPermissionsRequested>(_onCheck);
    on<RequestPermissionsRequested>(_onRequest);
    on<OpenAppSettingsRequested>(_onOpenSettings);
  }

  Future<void> _onCheck(
    CheckPermissionsRequested event,
    Emitter<PermissionState> emit,
  ) async {
    final cameraStatus = await Permission.camera.status;
    final micStatus = await Permission.microphone.status;
    final notifStatus = Platform.isAndroid
        ? await Permission.notification.status
        : null;
    emit(
      PermissionStatusChanged(
        camera: cameraStatus,
        microphone: micStatus,
        notification: notifStatus,
      ),
    );
  }

  Future<void> _onRequest(
    RequestPermissionsRequested event,
    Emitter<PermissionState> emit,
  ) async {
    final permissions = [Permission.camera, Permission.microphone];
    if (Platform.isAndroid) permissions.add(Permission.notification);
    final statuses = await permissions.request();
    log('Permissions: $statuses');
    emit(
      PermissionStatusChanged(
        camera: statuses[Permission.camera]!,
        microphone: statuses[Permission.microphone]!,
        notification: Platform.isAndroid
            ? statuses[Permission.notification]!
            : null,
      ),
    );
  }

  Future<void> _onOpenSettings(
    OpenAppSettingsRequested event,
    Emitter<PermissionState> emit,
  ) async {
    await openAppSettings();
  }
}
