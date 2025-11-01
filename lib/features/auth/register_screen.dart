
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/glass_card.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return GradientScaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: GlassCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: ListView(shrinkWrap: true, children: [
                      Text(loc.t('register'), style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 16),
                      TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Name')),
                      const SizedBox(height: 12),
                      TextFormField(controller: _email, decoration: InputDecoration(labelText: loc.t('email'))),
                      const SizedBox(height: 12),
                      TextFormField(controller: _password, obscureText: true, decoration: InputDecoration(labelText: loc.t('password'))),
                      const SizedBox(height: 16),
                      FilledButton(onPressed: () { if (_formKey.currentState!.validate()) context.go('/pick-location'); }, child: Text(loc.t('register')))
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
