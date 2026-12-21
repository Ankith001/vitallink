import 'package:vitallink/domain/entities/session_summary.dart';

abstract interface class SessionRepository {
  Future<void> save(SessionSummary summary);
}
