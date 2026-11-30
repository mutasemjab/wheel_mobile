import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_logo.dart';
import '../bloc/account_bloc.dart';

/// Sign in / create account tabs, with what an account unlocks.
class GuestAccountView extends StatelessWidget {
  const GuestAccountView({super.key});

  static const List<String> _fields = [
    'name',
    'email',
    'password',
    'password_confirmation',
  ];

  /// Field errors render under their inputs; the rest become SnackBars.
  static bool shownInline(Failure failure) =>
      failure is ValidationFailure &&
      _fields.any((f) => failure.fieldError(f) != null);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            tabs: [
              Tab(text: l10n.login),
              Tab(text: l10n.createAccount),
            ],
          ),
          const Expanded(
            child: TabBarView(children: [_LoginForm(), _RegisterForm()]),
          ),
        ],
      ),
    );
  }
}

String? _required(BuildContext context, String? v) =>
    (v == null || v.trim().isEmpty) ? context.l10n.requiredField : null;

ValidationFailure? _fieldErrors(AccountState s) =>
    s.failure is ValidationFailure ? s.failure! as ValidationFailure : null;

class _Benefits extends StatelessWidget {
  const _Benefits();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = Theme.of(context).textTheme.bodySmall;
    Widget row(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.accountBenefitsTitle,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: AppSpacing.sm),
            row(Icons.emoji_events_rounded, l10n.accountBenefitPredict),
            row(Icons.sports_soccer_rounded, l10n.accountBenefitGames),
            row(Icons.bookmark_rounded, l10n.accountBenefitSave),
            row(Icons.star_rounded, l10n.accountBenefitFavorite),
          ],
        ),
      ),
    );
  }
}

class _SubmitButton extends StatelessWidget {
  const _SubmitButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final busy = context.select<AccountBloc, bool>((b) => b.state.busy);
    return FilledButton(
      onPressed: busy ? null : onPressed,
      child: busy
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(label),
    );
  }
}

class _LoginForm extends StatefulWidget {
  const _LoginForm();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AccountBloc>().add(
      AccountLoginRequested(email: _email.text, password: _password.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final errors = _fieldErrors(context.watch<AccountBloc>().state);
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        children: [
          const Center(child: AppLogo(height: 64)),
          const SizedBox(height: AppSpacing.lg),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            textDirection: TextDirection.ltr,
            autofillHints: const [AutofillHints.email],
            decoration: InputDecoration(
              labelText: l10n.email,
              errorText: errors?.fieldError('email'),
            ),
            validator: (v) => _required(context, v),
          ),
          const SizedBox(height: AppSpacing.md),
          TextFormField(
            controller: _password,
            obscureText: true,
            textDirection: TextDirection.ltr,
            autofillHints: const [AutofillHints.password],
            decoration: InputDecoration(
              labelText: l10n.password,
              errorText: errors?.fieldError('password'),
            ),
            validator: (v) => _required(context, v),
            onFieldSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: AppSpacing.xl),
          _SubmitButton(label: l10n.login, onPressed: _submit),
          const SizedBox(height: AppSpacing.xl),
          const _Benefits(),
        ],
      ),
    );
  }
}

class _RegisterForm extends StatefulWidget {
  const _RegisterForm();

  @override
  State<_RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<_RegisterForm> {
  static const int _minPassword = 8;

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _email, _password, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AccountBloc>().add(
      AccountRegisterRequested(
        name: _name.text,
        email: _email.text,
        password: _password.text,
        passwordConfirmation: _confirm.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final errors = _fieldErrors(context.watch<AccountBloc>().state);
    final config = context.read<ApiConfig>();
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        children: [
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            autofillHints: const [AutofillHints.name],
            decoration: InputDecoration(
              labelText: l10n.displayName,
              errorText: errors?.fieldError('name'),
            ),
            validator: (v) => _required(context, v),
          ),
          const SizedBox(height: AppSpacing.md),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            textDirection: TextDirection.ltr,
            autofillHints: const [AutofillHints.email],
            decoration: InputDecoration(
              labelText: l10n.email,
              errorText: errors?.fieldError('email'),
            ),
            validator: (v) => _required(context, v),
          ),
          const SizedBox(height: AppSpacing.md),
          TextFormField(
            controller: _password,
            obscureText: true,
            textDirection: TextDirection.ltr,
            autofillHints: const [AutofillHints.newPassword],
            decoration: InputDecoration(
              labelText: l10n.password,
              helperText: l10n.passwordHint,
              errorText: errors?.fieldError('password'),
            ),
            validator: (v) =>
                (v ?? '').length < _minPassword ? l10n.passwordHint : null,
          ),
          const SizedBox(height: AppSpacing.md),
          TextFormField(
            controller: _confirm,
            obscureText: true,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(labelText: l10n.confirmPassword),
            validator: (v) =>
                v != _password.text ? l10n.passwordsDontMatch : null,
            onFieldSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: AppSpacing.xl),
          _SubmitButton(label: l10n.createAccount, onPressed: _submit),
          const SizedBox(height: AppSpacing.md),
          TextButton(
            onPressed: () => launchUrl(
              config.privacyPolicyUri,
              mode: LaunchMode.externalApplication,
            ),
            child: Text(l10n.registerAgreement, textAlign: TextAlign.center),
          ),
          const SizedBox(height: AppSpacing.md),
          const _Benefits(),
        ],
      ),
    );
  }
}
