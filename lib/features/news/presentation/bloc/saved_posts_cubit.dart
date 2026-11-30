import '../../../../core/bloc/data_cubit.dart';
import '../../../../core/entities/data_state.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/post.dart';
import '../../domain/usecases/saved_posts_usecases.dart';

/// The fan's bookmarked articles; provided app-wide for the bookmark button.
class SavedPostsCubit extends DataCubit<List<PostSummary>> {
  SavedPostsCubit(this._get, this._set);

  final GetSavedPosts _get;
  final SetPostSaved _set;

  @override
  Future<Result<List<PostSummary>>> fetch({required bool fromCache}) async =>
      // Personal data is never cached on disk.
      fromCache ? const Err(CacheFailure()) : _get();

  bool isSaved(String slug) => state.data?.any((p) => p.slug == slug) ?? false;

  /// Optimistic toggle; rolls back and returns the failure if the call fails.
  Future<Failure?> toggle(PostSummary post) async {
    final before = state.data ?? const <PostSummary>[];
    final saved = !isSaved(post.slug);
    emit(
      DataState(
        status: DataStatus.loaded,
        data: saved
            ? [post, ...before]
            : before.where((p) => p.slug != post.slug).toList(),
      ),
    );
    final result = await _set(post.slug, saved: saved);
    if (result case Err(:final failure)) {
      emit(DataState(status: DataStatus.loaded, data: before));
      return failure;
    }
    return null;
  }
}
