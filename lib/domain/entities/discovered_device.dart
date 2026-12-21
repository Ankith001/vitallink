import 'package:equatable/equatable.dart';

class DiscoveredDevice extends Equatable {
  const DiscoveredDevice({
    required this.id,
    required this.name,
    required this.rssi,
  });

  /// MAC address on Android, UUID on iOS.
  final String id;
  final String name;

  /// Signal strength in dBm; closer to 0 is stronger.
  final int rssi;

  @override
  List<Object?> get props => [id, name, rssi];
}
