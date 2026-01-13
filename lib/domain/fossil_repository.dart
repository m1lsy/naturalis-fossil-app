import 'fossil.dart';

abstract class FossilRepository {
  /// List screen depends on this. Teammate implementation should emit new fossils here.
  Stream<List<Fossil>> watchUnreviewed();

  /// Called when expert edits fields (name/comments) on edit screen.
  Future<void> updateExpertDraft({
    required String fossilId,
    String? expertName,
    String? expertComments,
    String? correctedName,
  });

  /// Called when expert confirms review (should remove from unreviewed list / mark reviewed in backend).
  Future<void> markReviewed({
    required String fossilId,
    String? expertName,
    String? expertComments,
    String? correctedName,
  });
}
