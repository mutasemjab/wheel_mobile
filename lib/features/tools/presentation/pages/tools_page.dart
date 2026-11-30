import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_theme.dart';

/// "أدوات الملعب": offline helpers for anyone organising a game.
class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget tool(
      IconData icon,
      String title,
      String subtitle,
      VoidCallback onTap,
    ) => Card(
      child: ListTile(
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title),
        subtitle: Text(subtitle),
        onTap: onTap,
      ),
    );
    return Scaffold(
      appBar: AppBar(title: Text(l10n.toolsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          tool(
            Icons.groups_rounded,
            l10n.teamPickerTitle,
            l10n.teamPickerSubtitle,
            () => context.push(AppRoutes.teamPicker),
          ),
          const SizedBox(height: AppSpacing.sm),
          tool(
            Icons.timer_rounded,
            l10n.matchTimerTitle,
            l10n.matchTimerSubtitle,
            () => context.push(AppRoutes.matchTimer),
          ),
          const SizedBox(height: AppSpacing.sm),
          tool(
            Icons.toll_rounded,
            l10n.coinTossTitle,
            l10n.coinTossSubtitle,
            () => _showCoinToss(context),
          ),
        ],
      ),
    );
  }

  static Future<void> _showCoinToss(BuildContext context) {
    final l10n = context.l10n;
    final heads = Random().nextBool();
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.coinTossTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              heads ? Icons.looks_one_rounded : Icons.looks_two_rounded,
              size: 72,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              heads ? l10n.coinHeads : l10n.coinTails,
              style: Theme.of(dialogContext).textTheme.headlineSmall,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              _showCoinToss(context);
            },
            child: Text(l10n.tossAgain),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
  }
}
