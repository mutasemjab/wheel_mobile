import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';
import '../../domain/team_picker.dart';

/// Enter names (with a 1–3 level), choose the number of teams, split fairly.
/// All view state; the splitting rule lives in [splitTeams].
class TeamPickerPage extends StatefulWidget {
  const TeamPickerPage({super.key});

  @override
  State<TeamPickerPage> createState() => _TeamPickerPageState();
}

class _TeamPickerPageState extends State<TeamPickerPage> {
  static const List<int> _teamOptions = [2, 3, 4];

  final _name = TextEditingController();
  final List<PickPlayer> _players = [];
  int _teamCount = 2;
  List<List<PickPlayer>>? _teams;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _add() {
    final name = _name.text.trim();
    if (name.isEmpty || _players.any((p) => p.name == name)) return;
    setState(() {
      _players.add(PickPlayer(name));
      _teams = null;
    });
    _name.clear();
  }

  String _teamName(int i) => context.l10n.teamN(String.fromCharCode(65 + i));

  void _share() {
    final teams = _teams;
    if (teams == null) return;
    final text = [
      for (var i = 0; i < teams.length; i++)
        '${_teamName(i)}: ${teams[i].map((p) => p.name).join('، ')}',
    ].join('\n');
    SharePlus.instance.share(ShareParams(text: text));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final teams = _teams;
    final canSplit = _players.length >= _teamCount;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.teamPickerTitle),
        actions: [
          if (teams != null)
            IconButton(
              tooltip: l10n.share,
              icon: const Icon(Icons.share_rounded),
              onPressed: _share,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          TextField(
            controller: _name,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _add(),
            decoration: InputDecoration(
              labelText: l10n.playerNameField,
              suffixIcon: IconButton(
                icon: const Icon(Icons.person_add_rounded),
                onPressed: _add,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.levelHint, style: text.bodySmall),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (var i = 0; i < _players.length; i++)
                InputChip(
                  label: Text('${_players[i].name} ${'★' * _players[i].level}'),
                  onPressed: () => setState(() {
                    _players[i] = _players[i].nextLevel();
                    _teams = null;
                  }),
                  onDeleted: () => setState(() {
                    _players.removeAt(i);
                    _teams = null;
                  }),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Text(l10n.teamCount, style: text.titleSmall),
              const SizedBox(width: AppSpacing.md),
              for (final n in _teamOptions)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
                  child: ChoiceChip(
                    label: Text('$n'),
                    selected: _teamCount == n,
                    onSelected: (_) => setState(() {
                      _teamCount = n;
                      _teams = null;
                    }),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          FilledButton.icon(
            onPressed: canSplit
                ? () =>
                      setState(() => _teams = splitTeams(_players, _teamCount))
                : null,
            icon: const Icon(Icons.shuffle_rounded),
            label: Text(teams == null ? l10n.splitTeams : l10n.reshuffle),
          ),
          if (!canSplit)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: Text(
                l10n.addMorePlayers(_teamCount),
                style: text.bodySmall,
                textAlign: TextAlign.center,
              ),
            ),
          if (teams != null)
            for (var i = 0; i < teams.length; i++)
              Card(
                margin: const EdgeInsets.only(top: AppSpacing.md),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _teamName(i),
                              style: text.titleMedium?.copyWith(
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                          Text(
                            '${l10n.teamLevel}: ${teamStrength(teams[i])}',
                            style: text.labelSmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(teams[i].map((p) => p.name).join('، ')),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
