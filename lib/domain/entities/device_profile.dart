import 'package:equatable/equatable.dart';

class DeviceProfile extends Equatable {
  const DeviceProfile({
    required this.model,
    required this.manufacturer,
    required this.alertLowBpm,
    required this.alertHighBpm,
  });

  final String model;
  final String manufacturer;
  final int alertLowBpm;
  final int alertHighBpm;

  static const fallback = DeviceProfile(
    model: '',
    manufacturer: '',
    alertLowBpm: 45,
    alertHighBpm: 120,
  );

  @override
  List<Object?> get props => [model, manufacturer, alertLowBpm, alertHighBpm];
}
