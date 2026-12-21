import 'package:equatable/equatable.dart';

class SessionSummary extends Equatable {
  const SessionSummary({
    required this.deviceId,
    required this.startedAt,
    required this.endedAt,
    required this.sampleCount,
    required this.minBpm,
    required this.maxBpm,
    required this.avgBpm,
    required this.alertCount,
  });

  final String deviceId;
  final DateTime startedAt;
  final DateTime endedAt;
  final int sampleCount;
  final int minBpm;
  final int maxBpm;
  final double avgBpm;
  final int alertCount;

  Map<String, Object> toJson() => {
        'deviceId': deviceId,
        'startedAt': startedAt.toUtc().toIso8601String(),
        'endedAt': endedAt.toUtc().toIso8601String(),
        'sampleCount': sampleCount,
        'minBpm': minBpm,
        'maxBpm': maxBpm,
        'avgBpm': avgBpm,
        'alertCount': alertCount,
      };

  @override
  List<Object?> get props => [
        deviceId,
        startedAt,
        endedAt,
        sampleCount,
        minBpm,
        maxBpm,
        avgBpm,
        alertCount,
      ];
}
