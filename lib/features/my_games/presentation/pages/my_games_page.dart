import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/entities/enums.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/data_state_view.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../account/presentation/bloc/account_bloc.dart';
import '../../../account/presentation/widgets/sign_in_prompt.dart';
import '../../domain/entities/fan_game.dart';
import '../bloc/my_games_cubit.dart';
import '../widgets/game_form_sheet.dart';

/// "مبارياتي": a personal log of the matches the fan plays, with totals.
class MyGamesPage extends StatelessWidget {
  const MyGamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final signedIn = context.select<AccountBloc, bool>(
      (b) => b.state.isSignedIn,
    );
    return Scaffold(
      appBar: AppBar(title: Text(l10n.myGamesTitle)),
      floatingActionButton: signedIn
          ? FloatingActionButton.extended(
              onPressed: () => showGameFormSheet(context),
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addGame),
            )
          : null,
      body: signedIn
          ? DataStateView<MyGamesCubit, MyGames>(
              builder: (context, data) => _GamesList(data: data),
            )
          : SignInPrompt(
              icon: Icons.sports_soccer_rounded,
              message: l10n.accountBenefitGames,
            ),
    );
  }
}

class _GamesList extends StatelessWidget {
  const _GamesList({required this.data});

  final MyGames data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.xxl * 3,
      ),
      children: [
        _StatsCard(stats: data.stats),
        const SizedBox(height: AppSpacing.md),
        if (data.games.isEmpty)
          EmptyView(message: l10n.noGamesYet, icon: Icons.sports_soccer_rounded)
        else
          for (final g in data.games)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: _resultColor(
                    g.result,
                  ).withValues(alpha: 0.25),
                  child: Text(
                    '${g.teamScore}–${g.opponentScore}',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ),
                title: Text(g.opponent ?? l10n.friendlyGame),
                subtitle: Text(
                  [
                    g.playedOn,
                    if (g.goals > 0) '${l10n.statGoals}: ${g.goals}',
                    if (g.assists > 0) '${l10n.statAssists}: ${g.assists}',
                  ].join(' · '),
                ),
                onTap: () => showGameFormSheet(context, game: g),
              ),
            ),
      ],
    );
  }

  static Color _resultColor(MatchResult r) => switch (r) {
    MatchResult.win => AppColors.positive,
    MatchResult.draw => AppColors.neutral,
    MatchResult.loss => AppColors.negative,
  };
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.stats});

  final GameStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    Widget cell(String value, String label) => Expanded(
      child: Column(
        children: [
          Text(value, style: text.titleLarge),
          Text(label, style: text.labelSmall, textAlign: TextAlign.center),
        ],
      ),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            Row(
              children: [
                cell('${stats.played}', l10n.statMatches),
                cell('${stats.wins}', l10n.statWins),
                cell('${stats.draws}', l10n.statDraws),
                cell('${stats.losses}', l10n.statLosses),
              ],
            ),
            const Divider(height: AppSpacing.xl),
            Row(
              children: [
                cell('${stats.goals}', l10n.statGoals),
                cell('${stats.assists}', l10n.statAssists),
                cell(
                  stats.goalsPerGame.toStringAsFixed(2),
                  l10n.statGoalsPerMatch,
                ),
                cell('${stats.winPct}%', l10n.winPct),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
