import '../../../core/errors/failure.dart';
import '../../../mocks/mock_backend_store.dart';
import '../domain/report_models.dart';

abstract interface class ReportsRepository {
  Future<SessionReport?> latestReport();
  Future<List<SessionReport>> history();
  Future<SessionReport> getReport(String id);
  Future<void> markSeen(String id);
  Future<void> submitFeedback(String id, {required int rating, String? comment});
  Stream<void> get changes;
}

class MockReportsRepository implements ReportsRepository {
  MockReportsRepository(this._store);
  final MockBackendStore _store;

  @override
  Future<SessionReport?> latestReport() async => _store.reports().firstOrNull;

  @override
  Future<List<SessionReport>> history() async => _store.reports();

  @override
  Future<SessionReport> getReport(String id) async {
    final r = _store.report(id);
    if (r == null) throw StateError('Report $id not found');
    return r;
  }

  @override
  Future<void> markSeen(String id) async {
    final r = _store.report(id);
    if (r != null && !r.seen) await _store.putReport(r.copyWith(seen: true));
  }

  @override
  Future<void> submitFeedback(String id, {required int rating, String? comment}) async {
    final r = await getReport(id);
    await _store.putReport(r.copyWith(
      feedback: ReportFeedback(rating: rating, comment: comment, submittedAt: _store.now()),
    ));
  }

  @override
  Stream<void> get changes => _store.changes;
}

/// TODO(backend): GET /v1/reports, GET /v1/reports/{id}, POST /v1/reports/{id}/feedback.
class RealReportsRepository implements ReportsRepository {
  static const _file = 'lib/features/reports/data/reports_repository.dart (RealReportsRepository)';

  @override
  Future<SessionReport?> latestReport() =>
      throw UnimplementedError(notImplemented('ReportsRepository.latestReport', _file));

  @override
  Future<List<SessionReport>> history() =>
      throw UnimplementedError(notImplemented('ReportsRepository.history', _file));

  @override
  Future<SessionReport> getReport(String id) =>
      throw UnimplementedError(notImplemented('ReportsRepository.getReport', _file));

  @override
  Future<void> markSeen(String id) =>
      throw UnimplementedError(notImplemented('ReportsRepository.markSeen', _file));

  @override
  Future<void> submitFeedback(String id, {required int rating, String? comment}) =>
      throw UnimplementedError(notImplemented('ReportsRepository.submitFeedback', _file));

  @override
  Stream<void> get changes => const Stream.empty();
}
