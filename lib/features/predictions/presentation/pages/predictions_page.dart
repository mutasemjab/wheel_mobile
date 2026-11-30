import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/data_state_view.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../account/presentation/bloc/account_bloc.dart';
import '../../../account/presentation/widgets/sign_in_prompt.dart';
import '../../domain/entities/prediction.dart';
import '../bloc/predictions_cubits.dart';
import '../widgets/prediction_widgets.dart';

/// Prediction game: my predictions and the fans' leaderboard.
class PredictionsPage extends StatelessWidget {
  const PredictionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.predictionsTitle),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.myPredictions),
              Tab(text: l10n.leaderboardTab),
            ],
          ),
        ),
        body: const TabBarView(children: [_MineTab(), _LeaderboardTab()]),
      ),
    );
  }
}

class _MineTab extends StatelessWidget {
  const _MineTab();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final signedIn = context.select<AccountBloc, bool>(
      (b) => b.state.isSignedIn,
    );
    if (!signedIn) {
      return SignInPrompt(
        icon: Icons.emoji_events_rounded,
        message: l10n.accountBenefitPredict,
      );
    }
    return DataStateView<MyPredictionsCubit, MyPredictions>(
      builder: (context, data) => ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.stars_rounded, color: AppColors.accent),
              title: Text(l10n.totalPoints),
              trailing: Text(
                '${data.totalPoints}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Text(
              l10n.predictionRules,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          if (data.items.isEmpty)
            EmptyView(
              message: l10n.noPredictionsYet,
              icon: Icons.emoji_events_outlined,
            )
          else
            for (final p in data.items)
              Card(
                child: ListTile(
                  title: Text(l10n.liveVs(p.fixture.opponent)),
                  subtitle: Text(
                    [
                      '${p.fixture.date} · ${p.fixture.time}',
                      if (p.fixture.hasResult)
                        l10n.finalScore(
                          '${p.fixture.resultUs} – ${p.fixture.resultThem}',
                        ),
                    ].join('\n'),
                  ),
                  isThreeLine: p.fixture.hasResult,
                  trailing: PredictionResultChip(prediction: p),
                  onTap: p.fixture.acceptsPredictions
                      ? () => showPredictSheet(context, p.fixture, p)
                      : null,
                ),
              ),
          const SizedBox(height: AppSpacing.lg),
          OutlinedButton.icon(
            onPressed: () => context.go(AppRoutes.matches),
            icon: const Icon(Icons.event_rounded),
            label: Text(l10n.predictUpcoming),
          ),
        ],
      ),
    );
  }
}

class _LeaderboardTab extends StatelessWidget {
  const _LeaderboardTab();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final myId = context.select<AccountBloc, int?>((b) => b.state.fan?.id);
    return DataStateView<PredictionsLeaderboardCubit, List<LeaderboardEntry>>(
      isEmpty: (rows) => rows.isEmpty,
      builder: (context, rows) => ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.lg),
        itemCount: rows.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.xs),
        itemBuilder: (context, i) {
          final r = rows[i];
          final isMe = r.fanId == myId;
          return Card(
            color: isMe ? AppColors.accent.withValues(alpha: 0.18) : null,
            child: ListTile(
              leading: CircleAvatar(child: Text('${r.rank}')),
              title: Text(isMe ? '${r.name} (${l10n.you})' : r.name),
              subtitle: Text(l10n.exactHits(r.exact)),
              trailing: Text(
                l10n.pointsEarned(r.points),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          );
        },
      ),
    );
  }
}
