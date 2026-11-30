import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../../../core/result/guard.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/json_parsing.dart';
import '../../domain/entities/post.dart';
import '../../domain/repositories/saved_posts_repository.dart';
import '../models/post_model.dart';

class SavedPostsRepositoryImpl implements SavedPostsRepository {
  SavedPostsRepositoryImpl(this._dio, {required this.hasSession});

  final Dio _dio;
  final Future<bool> Function() hasSession;

  @override
  Future<Result<List<PostSummary>>> getSaved() => guard(() async {
    if (!await hasSession()) return const <PostSummary>[];
    final r = await _dio.get<Object?>(ApiEndpoints.accountSavedPosts);
    return PostSummaryModel.listFromJson(dataOf(r.data));
  });

  @override
  Future<Result<void>> setSaved(String slug, {required bool saved}) =>
      guard(() async {
        final path = ApiEndpoints.accountSavedPost(slug);
        await (saved ? _dio.put<Object?>(path) : _dio.delete<Object?>(path));
      });
}
