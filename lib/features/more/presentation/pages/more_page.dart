import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/routes.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../account/domain/entities/fan.dart';
import '../../../account/presentation/bloc/account_bloc.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../home/presentation/bloc/home_cubit.dart';

/// "المزيد": account, predictions, my games, pitch tools, saved articles,
/// standings, comparison, team, rules, live, site, admin, about, privacy.
class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final loggedIn = context.watch<AuthBloc>().state is AuthAuthenticated;
    final fan = context.select<AccountBloc, Fan?>((b) => b.state.fan);
    final siteUrl = context.select<HomeCubit, String?>(
      (c) => c.state.data?.team.publicSiteUrl,
    );
    Widget tile(IconData icon, String label, VoidCallback onTap) => Card(
      child: ListTile(leading: Icon(icon), title: Text(label), onTap: onTap),
    );
    const gap = SizedBox(height: AppSpacing.sm);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.moreTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          const Center(child: AppLogo(height: 72)),
          const SizedBox(height: AppSpacing.lg),
          Card(
            child: ListTile(
              leading: const Icon(Icons.account_circle_rounded, size: 36),
              title: Text(fan?.name ?? l10n.signInOrRegister),
              subtitle: Text(
                fan == null ? l10n.accountBenefitPredict : l10n.myAccount,
              ),
              trailing: const Icon(Icons.chevron_left_rounded),
              onTap: () => context.push(AppRoutes.account),
            ),
          ),
          gap,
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
            Icons.handyman_rounded,
            l10n.toolsTitle,
            () => context.push(AppRoutes.tools),
          ),
          gap,
          tile(
            Icons.bookmark_rounded,
            l10n.savedPostsTitle,
            () => context.push(AppRoutes.savedPosts),
          ),
          const SizedBox(height: AppSpacing.lg),
          tile(
            Icons.leaderboard_rounded,
            l10n.navStandings,
            () => context.push(AppRoutes.standings),
          ),
          gap,
          tile(
            Icons.compare_arrows_rounded,
            l10n.compareTitle,
            () => context.push(AppRoutes.compare),
          ),
          gap,
          tile(
            Icons.shield_rounded,
            l10n.teamInfo,
            () => context.push(AppRoutes.team),
          ),
          gap,
          tile(
            Icons.rule_rounded,
            l10n.rulesTitle,
            () => context.push(AppRoutes.rules),
          ),
          gap,
          tile(
            Icons.sensors_rounded,
            l10n.liveTitle,
            () => context.push(AppRoutes.live),
          ),
          if (siteUrl != null) ...[
            gap,
            tile(
              Icons.public_rounded,
              l10n.publicSite,
              () => launchUrl(
                Uri.parse(siteUrl),
                mode: LaunchMode.externalApplication,
              ),
            ),
          ],
          gap,
          tile(
            Icons.admin_panel_settings_rounded,
            loggedIn ? l10n.adminPanel : l10n.adminLogin,
            () => context.push(loggedIn ? AppRoutes.admin : AppRoutes.login),
          ),
          gap,
          tile(
            Icons.info_outline_rounded,
            l10n.about,
            () => showAboutDialog(
              context: context,
              applicationName: l10n.appTitle,
              applicationIcon: const AppLogo(height: 48),
              children: [Text(l10n.aboutText)],
            ),
          ),
          gap,
          tile(
            Icons.privacy_tip_rounded,
            l10n.privacyPolicy,
            () => launchUrl(
              context.read<ApiConfig>().privacyPolicyUri,
              mode: LaunchMode.externalApplication,
            ),
          ),
        ],
      ),
    );
  }
}
