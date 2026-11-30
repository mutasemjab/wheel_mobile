import '../../../../core/result/result.dart';
import '../entities/post.dart';

/// Articles the signed-in fan bookmarked (empty for guests).
abstract interface class SavedPostsRepository {
  Future<Result<List<PostSummary>>> getSaved();

  Future<Result<void>> setSaved(String slug, {required bool saved});
}
