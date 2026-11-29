import 'package:expressive_kit/src/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppDeviceInfo', () {
    const fullDeviceInfo = AppDeviceInfo(
      id: 'device_123',
      platform: 'android',
      versionRelease: '14',
      osBuild: 34,
      securityPatch: '2026-10-01',
      model: 'Pixel 9 Pro',
      brand: 'Google',
      architecture: 'arm64-v8a',
      processor: 'Tensor G4',
      cpuCores: 8,
      physicalRamMb: 16384,
      availableRamMb: 8192,
      isLowRamDevice: false,
      isPhysicalDevice: true,
    );

    test('supports value equality via Equatable', () {
      const anotherSame = AppDeviceInfo(
        id: 'device_123',
        platform: 'android',
        versionRelease: '14',
        osBuild: 34,
        securityPatch: '2026-10-01',
        model: 'Pixel 9 Pro',
        brand: 'Google',
        architecture: 'arm64-v8a',
        processor: 'Tensor G4',
        cpuCores: 8,
        physicalRamMb: 16384,
        availableRamMb: 8192,
        isLowRamDevice: false,
        isPhysicalDevice: true,
      );

      const differentDevice = AppDeviceInfo(
        id: 'device_456',
        versionRelease: '13',
      );

      expect(fullDeviceInfo, equals(anotherSame));
      expect(fullDeviceInfo == differentDevice, isFalse);
      expect(
        fullDeviceInfo.props,
        containsAll([
          'device_123',
          'android',
          '14',
          34,
          '2026-10-01',
          'Pixel 9 Pro',
          'Google',
          'arm64-v8a',
          'Tensor G4',
          8,
          16384,
          8192,
          false,
          true,
        ]),
      );
    });

    test('toJson returns correct map representation', () {
      final json = fullDeviceInfo.toJson();

      expect(json, {
        'id': 'device_123',
        'platform': 'android',
        'versionRelease': '14',
        'osBuild': 34,
        'securityPatch': '2026-10-01',
        'model': 'Pixel 9 Pro',
        'brand': 'Google',
        'architecture': 'arm64-v8a',
        'processor': 'Tensor G4',
        'cpuCores': 8,
        'physicalRamMb': 16384,
        'availableRamMb': 8192,
        'isLowRamDevice': false,
        'isPhysicalDevice': true,
      });
    });

    test('toJson omits null fields', () {
      const minimal = AppDeviceInfo(id: 'device_min');
      expect(minimal.toJson(), {'id': 'device_min'});
    });

    test('fromJson reconstructs instance correctly from complete map', () {
      final json = {
        'id': 'device_123',
        'platform': 'android',
        'versionRelease': '14',
        'osBuild': 34,
        'securityPatch': '2026-10-01',
        'model': 'Pixel 9 Pro',
        'brand': 'Google',
        'architecture': 'arm64-v8a',
        'processor': 'Tensor G4',
        'cpuCores': 8,
        'physicalRamMb': 16384,
        'availableRamMb': 8192,
        'isLowRamDevice': false,
        'isPhysicalDevice': true,
      };

      final parsed = AppDeviceInfo.fromJson(json);

      expect(parsed, equals(fullDeviceInfo));
    });

    test(
      'fromJson supports legacy keys sdkInt, physicalRamSize, availableRamSize',
      () {
        final json = {
          'id': 'device_legacy',
          'sdkInt': 34,
          'physicalRamSize': 16384,
          'availableRamSize': 8192,
        };

        final parsed = AppDeviceInfo.fromJson(json);

        expect(parsed.id, 'device_legacy');
        expect(parsed.osBuild, 34);
        expect(parsed.physicalRamMb, 16384);
        expect(parsed.availableRamMb, 8192);
      },
    );

    test('fromJson handles minimal and null values gracefully', () {
      final parsed = AppDeviceInfo.fromJson(const {'id': 'device_min'});

      expect(parsed.id, 'device_min');
      expect(parsed.platform, isNull);
      expect(parsed.versionRelease, isNull);
      expect(parsed.osBuild, isNull);
      expect(parsed.securityPatch, isNull);
      expect(parsed.model, isNull);
      expect(parsed.brand, isNull);
      expect(parsed.architecture, isNull);
      expect(parsed.processor, isNull);
      expect(parsed.cpuCores, isNull);
      expect(parsed.physicalRamMb, isNull);
      expect(parsed.availableRamMb, isNull);
      expect(parsed.isLowRamDevice, isNull);
      expect(parsed.isPhysicalDevice, isNull);
    });

    test('fromJson handles empty map fallback for id', () {
      final parsed = AppDeviceInfo.fromJson(const {});
      expect(parsed.id, '');
    });

    test('copyWith updates specified fields and preserves others', () {
      final updated = fullDeviceInfo.copyWith(
        platform: 'wearos',
        model: 'Pixel 10 Pro',
        osBuild: 35,
        architecture: 'arm64',
        cpuCores: 10,
        physicalRamMb: 20480,
        availableRamMb: 10240,
        isLowRamDevice: true,
      );

      expect(updated.id, 'device_123');
      expect(updated.platform, 'wearos');
      expect(updated.model, 'Pixel 10 Pro');
      expect(updated.osBuild, 35);
      expect(updated.architecture, 'arm64');
      expect(updated.cpuCores, 10);
      expect(updated.physicalRamMb, 20480);
      expect(updated.availableRamMb, 10240);
      expect(updated.isLowRamDevice, true);
      expect(updated.brand, 'Google');
      expect(updated.processor, 'Tensor G4');

      final unmodified = fullDeviceInfo.copyWith();
      expect(unmodified, equals(fullDeviceInfo));
    });
  });
}
