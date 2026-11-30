import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/data_state_view.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../account/presentation/bloc/account_bloc.dart';
import '../../../account/presentation/widgets/sign_in_prompt.dart';
import '../../domain/entities/post.dart';
import '../bloc/saved_posts_cubit.dart';
import '../widgets/post_card.dart';

/// "المحفوظة": bookmarked articles.
class SavedPostsPage extends StatelessWidget {
  const SavedPostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final signedIn = context.select<AccountBloc, bool>(
      (b) => b.state.isSignedIn,
    );
    return Scaffold(
      appBar: AppBar(title: Text(l10n.savedPostsTitle)),
      body: !signedIn
          ? SignInPrompt(
              icon: Icons.bookmark_rounded,
              message: l10n.accountBenefitSave,
            )
          : DataStateView<SavedPostsCubit, List<PostSummary>>(
              builder: (context, posts) => posts.isEmpty
                  ? ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        const SizedBox(height: AppSpacing.xxl),
                        EmptyView(
                          message: l10n.noSavedPosts,
                          icon: Icons.bookmark_border_rounded,
                        ),
                      ],
                    )
                  : ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      itemCount: posts.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.md),
                      itemBuilder: (_, i) => PostCard(
                        key: ValueKey(posts[i].slug),
                        post: posts[i],
                      ),
                    ),
            ),
    );
  }
}

/// Bookmark toggle for the article app bar (guests are sent to sign in).
class SavePostButton extends StatelessWidget {
  const SavePostButton({super.key, required this.post, required this.onGuest});

  final PostSummary post;
  final VoidCallback onGuest;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final signedIn = context.select<AccountBloc, bool>(
      (b) => b.state.isSignedIn,
    );
    final saved = context.select<SavedPostsCubit, bool>(
      (c) => c.isSaved(post.slug),
    );
    return IconButton(
      tooltip: saved ? l10n.unsavePost : l10n.savePost,
      icon: Icon(
        saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
      ),
      onPressed: () async {
        if (!signedIn) return onGuest();
        final failure = await context.read<SavedPostsCubit>().toggle(post);
        if (!context.mounted) return;
        if (failure != null) {
          showFailureSnack(context, failure);
        } else {
          showMessageSnack(context, saved ? l10n.postUnsaved : l10n.postSaved);
        }
      },
    );
  }
}
