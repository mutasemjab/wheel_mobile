import '../../../../core/result/result.dart';
import '../entities/post.dart';
import '../repositories/saved_posts_repository.dart';

class GetSavedPosts {
  const GetSavedPosts(this._repository);
  final SavedPostsRepository _repository;

  Future<Result<List<PostSummary>>> call() => _repository.getSaved();
}

class SetPostSaved {
  const SetPostSaved(this._repository);
  final SavedPostsRepository _repository;

  Future<Result<void>> call(String slug, {required bool saved}) =>
      _repository.setSaved(slug, saved: saved);
}
