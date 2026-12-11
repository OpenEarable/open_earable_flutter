import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_earable_flutter/src/fota/utils/mcumgr_device_id.dart';

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('MCUmgr receives uppercase Bluetooth addresses on native Android', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    const address = 'ab:cD:ef:12:34:56';
    expect(mcumgrDeviceId(address), kIsWeb ? address : 'AB:CD:EF:12:34:56');
  });

  test('other platforms keep the original device identifier', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    const uuid = 'ac02c34c-e560-4c70-8b05-15e28efdd25e';
    expect(mcumgrDeviceId(uuid), uuid);
  });
}
