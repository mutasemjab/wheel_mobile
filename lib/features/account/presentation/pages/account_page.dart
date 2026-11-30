import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/state_views.dart';
import '../bloc/account_bloc.dart';
import '../widgets/account_dialogs.dart';
import '../widgets/guest_account_view.dart';

/// "حسابي": sign in / register for guests; profile and account actions
/// (edit, password, sign out, delete) for signed-in fans.
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) => BlocConsumer<AccountBloc, AccountState>(
    listenWhen: (p, n) => n.notice != p.notice || n.failure != p.failure,
    listener: (context, state) {
      final l10n = context.l10n;
      final notice = state.notice;
      if (notice != null) {
        showMessageSnack(context, switch (notice) {
          AccountNotice.profileSaved => l10n.saved,
          AccountNotice.passwordChanged => l10n.passwordChanged,
          AccountNotice.deleted => l10n.accountDeleted,
          AccountNotice.signedOut => l10n.signedOut,
        });
      }
      final failure = state.failure;
      if (failure != null && !GuestAccountView.shownInline(failure)) {
        showFailureSnack(context, failure);
      }
    },
    builder: (context, state) => Scaffold(
      appBar: AppBar(title: Text(context.l10n.myAccount)),
      body: switch (state.status) {
        AccountStatus.unknown => const LoadingView(),
        AccountStatus.guest => const GuestAccountView(),
        AccountStatus.signedIn => _ProfileView(state: state),
      },
    ),
  );
}

class _ProfileView extends StatelessWidget {
  const _ProfileView({required this.state});

  final AccountState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fan = state.fan!;
    final text = Theme.of(context).textTheme;
    Widget tile(
      IconData icon,
      String label,
      VoidCallback? onTap, {
      Color? color,
    }) => Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(label, style: TextStyle(color: color)),
        onTap: state.busy ? null : onTap,
      ),
    );
    const gap = SizedBox(height: AppSpacing.sm);
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Center(
          child: CircleAvatar(
            radius: 36,
            backgroundColor: AppColors.accent,
            child: Text(
              fan.name.isEmpty ? '?' : fan.name.characters.first,
              style: text.headlineMedium?.copyWith(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(fan.name, textAlign: TextAlign.center, style: text.titleLarge),
        Text(
          fan.email,
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          style: text.bodySmall,
        ),
        if (state.busy) ...[
          const SizedBox(height: AppSpacing.md),
          const LinearProgressIndicator(),
        ],
        const SizedBox(height: AppSpacing.xl),
        tile(
          Icons.emoji_events_rounded,
          l10n.predictionsTitle,
          () => context.push(AppRoutes.predictions),
        ),
        gap,
        tile(
          Icons.sports_soccer_rounded,
          l10n.myGamesTitle,
          () => context.push(AppRoutes.myGames),
        ),
        gap,
        tile(
          Icons.bookmark_rounded,
          l10n.savedPostsTitle,
          () => context.push(AppRoutes.savedPosts),
        ),
        const SizedBox(height: AppSpacing.lg),
        tile(
          Icons.edit_rounded,
          l10n.editProfile,
          () => showEditProfileSheet(context, fan),
        ),
        gap,
        tile(
          Icons.lock_reset_rounded,
          l10n.changePassword,
          () => showChangePasswordSheet(context),
        ),
        gap,
        tile(
          Icons.logout_rounded,
          l10n.logout,
          () => context.read<AccountBloc>().add(const AccountLogoutRequested()),
        ),
        const SizedBox(height: AppSpacing.lg),
        tile(
          Icons.delete_forever_rounded,
          l10n.deleteAccount,
          () => showDeleteAccountDialog(context),
          color: AppColors.negative,
        ),
      ],
    );
  }
}
