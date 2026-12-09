import 'dart:async';

import 'package:flutter/material.dart';
import 'package:herafi_app/core/services/location_service.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';

class LocationFailure {
  static void show({
    required BuildContext context,
    required CurrentLocationFailure failure,
    required LocationService locationService,
  }) {
    final String message;
    final Future<bool> Function()? settingsAction;

    switch (failure) {
      case CurrentLocationFailure.serviceDisabled:
        message = context.l10n.failureLocationServiceDisabled;
        settingsAction = locationService.openLocationSettings;
      case CurrentLocationFailure.permissionDenied:
        message = context.l10n.failureLocationPermission;
        settingsAction = null;
      case CurrentLocationFailure.permissionPermanentlyDenied:
        message = context.l10n.failureLocationPermissionPermanentlyDenied;
        settingsAction = locationService.openAppSettings;
      case CurrentLocationFailure.timeout:
        message = context.l10n.failureLocationTimeout;
        settingsAction = null;
      case CurrentLocationFailure.unavailable:
        message = context.l10n.failureLocationUnavailable;
        settingsAction = null;
    }

    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: settingsAction == null
              ? null
              : SnackBarAction(
                  label: context.l10n.commonSettings,
                  onPressed: () {
                    final action = settingsAction;
                    if (action != null) {
                      unawaited(action());
                    }
                  },
                ),
        ),
      );
  }
}
