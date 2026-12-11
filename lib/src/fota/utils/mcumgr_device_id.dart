import 'package:flutter/foundation.dart';

/// Android's BluetoothAdapter.getRemoteDevice requires an uppercase MAC address.
String mcumgrDeviceId(String deviceId) =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android
        ? deviceId.toUpperCase()
        : deviceId;
