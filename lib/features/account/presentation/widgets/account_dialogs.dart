import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';
import '../../../players/domain/entities/player.dart';
import '../../../players/presentation/bloc/players_list_cubit.dart';
import '../../domain/entities/fan.dart';
import '../bloc/account_bloc.dart';

Widget _sheet(BuildContext context, List<Widget> children) => Padding(
  padding: EdgeInsets.fromLTRB(
    AppSpacing.lg,
    AppSpacing.lg,
    AppSpacing.lg,
    AppSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
  ),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: children,
  ),
);

/// Name + favourite player.
Future<void> showEditProfileSheet(BuildContext context, Fan fan) {
  final bloc = context.read<AccountBloc>();
  final players = context.read<PlayersListCubit>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: bloc),
        BlocProvider.value(value: players),
      ],
      child: _EditProfileSheet(fan: fan),
    ),
  );
}

class _EditProfileSheet extends StatefulWidget {
  const _EditProfileSheet({required this.fan});
  final Fan fan;

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  late final _name = TextEditingController(text: widget.fan.name);
  late String? _favorite = widget.fan.favoritePlayer;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final players =
        context.watch<PlayersListCubit>().state.data ?? const <Player>[];
    final known = players.any((p) => p.slug == _favorite);
    return _sheet(context, [
      Text(l10n.editProfile, style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: AppSpacing.lg),
      TextField(
        controller: _name,
        decoration: InputDecoration(labelText: l10n.displayName),
      ),
      const SizedBox(height: AppSpacing.md),
      DropdownButtonFormField<String?>(
        initialValue: known ? _favorite : null,
        decoration: InputDecoration(labelText: l10n.favoritePlayer),
        items: [
          DropdownMenuItem(value: null, child: Text(l10n.noFavorite)),
          for (final p in players)
            DropdownMenuItem(value: p.slug, child: Text(p.name)),
        ],
        onChanged: (v) => setState(() => _favorite = v),
      ),
      const SizedBox(height: AppSpacing.xl),
      FilledButton(
        onPressed: () {
          if (_name.text.trim().length < 2) return;
          context.read<AccountBloc>().add(
            AccountProfileSaved(name: _name.text, favoritePlayer: _favorite),
          );
          Navigator.of(context).pop();
        },
        child: Text(l10n.save),
      ),
    ]);
  }
}

Future<void> showChangePasswordSheet(BuildContext context) {
  final bloc = context.read<AccountBloc>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) =>
        BlocProvider.value(value: bloc, child: const _PasswordSheet()),
  );
}

class _PasswordSheet extends StatefulWidget {
  const _PasswordSheet();

  @override
  State<_PasswordSheet> createState() => _PasswordSheetState();
}

class _PasswordSheetState extends State<_PasswordSheet> {
  static const int _minPassword = 8;

  final _formKey = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    for (final c in [_current, _password, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget field(
      TextEditingController c,
      String label,
      String? Function(String?) validator,
    ) => Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: TextFormField(
        controller: c,
        obscureText: true,
        textDirection: TextDirection.ltr,
        decoration: InputDecoration(labelText: label),
        validator: validator,
      ),
    );
    return Form(
      key: _formKey,
      child: _sheet(context, [
        Text(
          l10n.changePassword,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: AppSpacing.lg),
        field(
          _current,
          l10n.currentPassword,
          (v) => (v ?? '').isEmpty ? l10n.requiredField : null,
        ),
        field(
          _password,
          l10n.newPassword,
          (v) => (v ?? '').length < _minPassword ? l10n.passwordHint : null,
        ),
        field(
          _confirm,
          l10n.confirmPassword,
          (v) => v != _password.text ? l10n.passwordsDontMatch : null,
        ),
        const SizedBox(height: AppSpacing.md),
        FilledButton(
          onPressed: () {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            context.read<AccountBloc>().add(
              AccountPasswordChanged(
                currentPassword: _current.text,
                password: _password.text,
                passwordConfirmation: _confirm.text,
              ),
            );
            Navigator.of(context).pop();
          },
          child: Text(l10n.save),
        ),
      ]),
    );
  }
}

/// Permanent deletion; explains what is removed and asks for the password.
Future<void> showDeleteAccountDialog(BuildContext context) async {
  final bloc = context.read<AccountBloc>();
  final password = TextEditingController();
  final l10n = context.l10n;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.deleteAccount),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.deleteAccountWarning),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: password,
            obscureText: true,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(labelText: l10n.password),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.negative),
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.deleteForever),
        ),
      ],
    ),
  );
  if (confirmed == true && password.text.isNotEmpty) {
    bloc.add(AccountDeleteRequested(password.text));
  }
  password.dispose();
}
