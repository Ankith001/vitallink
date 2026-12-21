import 'package:vitallink/domain/entities/device_profile.dart';

abstract interface class DeviceCatalogRepository {
  Future<DeviceProfile> fetchProfile(String deviceId);
}
