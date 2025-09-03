part of 'permission_bloc.dart';

abstract class PermissionEvent extends Equatable {
  const PermissionEvent();
  @override
  List<Object?> get props => [];
}

class CheckPermissionsRequested extends PermissionEvent {}

class RequestPermissionsRequested extends PermissionEvent {}

class OpenAppSettingsRequested extends PermissionEvent {}
