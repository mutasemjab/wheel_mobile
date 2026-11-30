import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../account/presentation/bloc/account_bloc.dart';
import '../../../fixtures/domain/entities/fixture.dart';
import '../../domain/entities/prediction.dart';
import '../bloc/predictions_cubits.dart';

/// Prediction row inside a fixture card: "توقّع النتيجة", or the fan's
/// prediction with its result once scored. Guests are sent to sign in.
class FixturePredictionRow extends StatelessWidget {
  const FixturePredictionRow({super.key, required this.fixture});

  final Fixture fixture;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final signedIn = context.select<AccountBloc, bool>(
      (b) => b.state.isSignedIn,
    );
    final mine = context.select<MyPredictionsCubit, Prediction?>(
      (c) => c.state.data?.forFixture(fixture.id),
    );
    if (!fixture.acceptsPredictions) {
      return mine == null
          ? const SizedBox.shrink()
          : PredictionResultChip(prediction: mine);
    }
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: OutlinedButton.icon(
        icon: const Icon(Icons.emoji_events_rounded),
        label: Text(
          mine == null
              ? l10n.predictScore
              : l10n.yourPrediction('${mine.us} – ${mine.them}'),
        ),
        onPressed: () => signedIn
            ? showPredictSheet(context, fixture, mine)
            : context.push(AppRoutes.account),
      ),
    );
  }
}

/// "توقعك 2–1 · +3".
class PredictionResultChip extends StatelessWidget {
  const PredictionResultChip({super.key, required this.prediction});

  final Prediction prediction;

  static Color color(PredictionStatus s) => switch (s) {
    PredictionStatus.exact => AppColors.positive,
    PredictionStatus.outcome => AppColors.accentSecondary,
    PredictionStatus.miss => AppColors.negative,
    PredictionStatus.pending => AppColors.neutral,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = prediction;
    final label = [
      l10n.yourPrediction('${p.us} – ${p.them}'),
      if (p.points != null) l10n.pointsEarned(p.points!),
    ].join(' · ');
    return Chip(
      avatar: const Icon(Icons.emoji_events_rounded, size: 18),
      label: Text(label),
      backgroundColor: color(p.status).withValues(alpha: 0.2),
    );
  }
}

Future<void> showPredictSheet(
  BuildContext context,
  Fixture fixture,
  Prediction? current,
) {
  final cubit = context.read<MyPredictionsCubit>();
  return showModalBottomSheet<void>(
    context: context,
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: _PredictSheet(fixture: fixture, current: current),
    ),
  );
}

class _PredictSheet extends StatefulWidget {
  const _PredictSheet({required this.fixture, this.current});

  final Fixture fixture;
  final Prediction? current;

  @override
  State<_PredictSheet> createState() => _PredictSheetState();
}

class _PredictSheetState extends State<_PredictSheet> {
  static const int _max = 20;

  late int _us = widget.current?.us ?? 0;
  late int _them = widget.current?.them ?? 0;
  bool _saving = false;

  Future<void> _save() async {
    setState(() => _saving = true);
    final failure = await context.read<MyPredictionsCubit>().predict(
      fixtureId: widget.fixture.id,
      us: _us,
      them: _them,
    );
    if (!mounted) return;
    if (failure != null) {
      setState(() => _saving = false);
      showFailureSnack(context, failure);
      return;
    }
    Navigator.of(context).pop();
    showMessageSnack(context, context.l10n.predictionSaved);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    Widget side(String label, int value, ValueChanged<int> onChanged) =>
        Expanded(
          child: Column(
            children: [
              Text(label, style: text.titleSmall, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.sm),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton.filledTonal(
                    onPressed: value > 0 ? () => onChanged(value - 1) : null,
                    icon: const Icon(Icons.remove_rounded),
                  ),
                  SizedBox(
                    width: 48,
                    child: Text(
                      '$value',
                      textAlign: TextAlign.center,
                      style: text.headlineMedium,
                    ),
                  ),
                  IconButton.filledTonal(
                    onPressed: value < _max ? () => onChanged(value + 1) : null,
                    icon: const Icon(Icons.add_rounded),
                  ),
                ],
              ),
            ],
          ),
        );
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.predictScore,
              style: text.titleLarge,
              textAlign: TextAlign.center,
            ),
            Text(
              '${widget.fixture.date} · ${widget.fixture.time}',
              style: text.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                side('WHEEL FC', _us, (v) => setState(() => _us = v)),
                side(
                  widget.fixture.opponent,
                  _them,
                  (v) => setState(() => _them = v),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.predictionRules,
              style: text.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
