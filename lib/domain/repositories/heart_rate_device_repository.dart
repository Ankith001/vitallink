import 'package:vitallink/domain/entities/discovered_device.dart';
import 'package:vitallink/domain/entities/heart_rate_sample.dart';
import 'package:vitallink/domain/entities/link_state.dart';

abstract interface class HeartRateDeviceRepository {
  Stream<List<DiscoveredDevice>> scan({
    Duration timeout = const Duration(seconds: 10),
  });
  Future<void> stopScan();
  Future<void> connect(String deviceId); // throws on failure
  Future<void> disconnect();
  Stream<LinkState> get linkState;
  Stream<HeartRateSample> get heartRate;
  Future<int?> readBatteryLevel(); // null = no Battery Service
}
