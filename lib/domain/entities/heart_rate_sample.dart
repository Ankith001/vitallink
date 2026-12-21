import 'package:equatable/equatable.dart';

class HeartRateSample extends Equatable {
  const HeartRateSample({
    required this.bpm,
    required this.at,
    this.rrIntervalsMs = const [],
    this.sensorContact,
    this.energyExpendedKj,
  });

  /// Heart rate in beats per minute.
  final int bpm;

  /// When the phone received the sample (used for the 60-second window).
  final DateTime at;

  /// Time between beats in milliseconds (used for heart rate variability).
  final List<double> rrIntervalsMs;

  /// Skin contact; null when this sensor does not report it.
  final bool? sensorContact;

  /// Optional energy expended field from the Bluetooth Heart Rate spec.
  final int? energyExpendedKj;

  @override
  List<Object?> get props => [
        bpm,
        at,
        rrIntervalsMs,
        sensorContact,
        energyExpendedKj,
      ];
}
