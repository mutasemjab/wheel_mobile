import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/fan_game.dart';
import '../bloc/my_games_cubit.dart';

/// Add or edit a game in "مبارياتي" (delete when editing).
Future<void> showGameFormSheet(BuildContext context, {FanGame? game}) {
  final cubit = context.read<MyGamesCubit>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: _GameForm(game: game),
    ),
  );
}

class _GameForm extends StatefulWidget {
  const _GameForm({this.game});

  final FanGame? game;

  @override
  State<_GameForm> createState() => _GameFormState();
}

class _GameFormState extends State<_GameForm> {
  static const int _maxScore = 99;

  late final _opponent = TextEditingController(text: widget.game?.opponent);
  late final _notes = TextEditingController(text: widget.game?.notes);
  late String _date = widget.game?.playedOn ?? DateUtilsX.toApi(DateTime.now());
  late int _us = widget.game?.teamScore ?? 0;
  late int _them = widget.game?.opponentScore ?? 0;
  late int _goals = widget.game?.goals ?? 0;
  late int _assists = widget.game?.assists ?? 0;
  bool _busy = false;

  @override
  void dispose() {
    _opponent.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.tryParse(_date) ?? now,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
    );
    if (picked != null) setState(() => _date = DateUtilsX.toApi(picked));
  }

  Future<void> _run(Future<Failure?> Function() action) async {
    setState(() => _busy = true);
    final failure = await action();
    if (!mounted) return;
    if (failure != null) {
      setState(() => _busy = false);
      showFailureSnack(context, failure);
      return;
    }
    Navigator.of(context).pop();
  }

  void _save() => _run(
    () => context.read<MyGamesCubit>().save(
      FanGame(
        id: widget.game?.id,
        playedOn: _date,
        opponent: _opponent.text.trim().isEmpty ? null : _opponent.text.trim(),
        teamScore: _us,
        opponentScore: _them,
        goals: _goals,
        assists: _assists,
        notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    Widget counter(String label, int value, ValueChanged<int> onChanged) =>
        Expanded(
          child: Column(
            children: [
              Text(label, style: text.labelMedium, textAlign: TextAlign.center),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: value > 0 ? () => onChanged(value - 1) : null,
                    icon: const Icon(Icons.remove_circle_outline_rounded),
                  ),
                  Text('$value', style: text.titleLarge),
                  IconButton(
                    onPressed: value < _maxScore
                        ? () => onChanged(value + 1)
                        : null,
                    icon: const Icon(Icons.add_circle_outline_rounded),
                  ),
                ],
              ),
            ],
          ),
        );
    final id = widget.game?.id;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              id == null ? l10n.addGame : l10n.editGame,
              style: text.titleLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_month_rounded),
              title: Text(_date),
              onTap: _pickDate,
            ),
            TextField(
              controller: _opponent,
              maxLength: 80,
              decoration: InputDecoration(labelText: l10n.opponentOptional),
            ),
            Row(
              children: [
                counter(l10n.myTeam, _us, (v) => setState(() => _us = v)),
                counter(l10n.opponent, _them, (v) => setState(() => _them = v)),
              ],
            ),
            Row(
              children: [
                counter(
                  l10n.statGoals,
                  _goals,
                  (v) => setState(() => _goals = v),
                ),
                counter(
                  l10n.statAssists,
                  _assists,
                  (v) => setState(() => _assists = v),
                ),
              ],
            ),
            TextField(
              controller: _notes,
              maxLength: 300,
              decoration: InputDecoration(labelText: l10n.noteField),
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton(
              onPressed: _busy ? null : _save,
              child: Text(l10n.save),
            ),
            if (id != null)
              TextButton(
                onPressed: _busy
                    ? null
                    : () => _run(() => context.read<MyGamesCubit>().delete(id)),
                child: Text(l10n.deleteGame),
              ),
          ],
        ),
      ),
    );
  }
}
