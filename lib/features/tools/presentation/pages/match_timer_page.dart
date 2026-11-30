import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/ticker_builder.dart';
import '../bloc/match_timer_cubit.dart';

/// Pitch-side clock and scoreboard for any game.
class MatchTimerPage extends StatelessWidget {
  const MatchTimerPage({super.key});

  static String _format(int ms) {
    final total = ms ~/ Duration.millisecondsPerSecond;
    final m = (total ~/ 60).toString().padLeft(2, '0');
    final s = (total % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return BlocBuilder<MatchTimerCubit, MatchTimerState>(
      builder: (context, state) {
        final cubit = context.read<MatchTimerCubit>();
        Widget side(String name, int score, bool home) => Expanded(
          child: Column(
            children: [
              Text(name, style: text.titleMedium),
              Text('$score', style: text.displayMedium),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: score > 0
                        ? () => cubit.goal(home: home, delta: -1)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline_rounded),
                  ),
                  FilledButton(
                    onPressed: () => cubit.goal(home: home),
                    child: Text(l10n.goalPlus),
                  ),
                ],
              ),
            ],
          ),
        );
        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.matchTimerTitle),
            actions: [
              IconButton(
                tooltip: l10n.reset,
                icon: const Icon(Icons.restart_alt_rounded),
                onPressed: state.isPristine
                    ? null
                    : () async {
                        final ok = await confirmDialog(
                          context,
                          message: l10n.resetTimerConfirm,
                        );
                        if (ok) cubit.reset();
                      },
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              TickerBuilder(
                builder: (context, _) {
                  final now = cubit.nowMs();
                  final over = state.halfReached(now);
                  return Column(
                    children: [
                      Text(
                        _format(state.elapsedMs(now)),
                        textAlign: TextAlign.center,
                        style: text.displayLarge?.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                          color: over ? AppColors.accent : null,
                        ),
                      ),
                      if (over)
                        Text(
                          l10n.halfTimeReached,
                          style: text.titleSmall?.copyWith(
                            color: AppColors.accent,
                          ),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: AppSpacing.md),
              Center(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(180, 56),
                  ),
                  onPressed: cubit.toggle,
                  icon: Icon(
                    state.isRunning
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                  ),
                  label: Text(
                    state.isRunning ? l10n.clockPause : l10n.clockStart,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                children: [
                  side(l10n.teamN('A'), state.home, true),
                  side(l10n.teamN('B'), state.away, false),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(l10n.halfLength, style: text.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  for (final m in MatchTimerState.halfOptions)
                    ChoiceChip(
                      label: Text(l10n.minutesShort(m)),
                      selected: state.halfMinutes == m,
                      onSelected: (_) => cubit.setHalf(m),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
