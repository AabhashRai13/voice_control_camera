part of 'permission_bloc.dart';

abstract class PermissionState extends Equatable {
  const PermissionState();
  @override
  List<Object?> get props => [];
}

class PermissionInitial extends PermissionState {
  const PermissionInitial();
}

class PermissionStatusChanged extends PermissionState {
  final PermissionStatus camera;
  final PermissionStatus microphone;
  final PermissionStatus? notification;

  const PermissionStatusChanged({
    required this.camera,
    required this.microphone,
    this.notification,
  });

  @override
  List<Object?> get props => [camera, microphone, notification];
}
