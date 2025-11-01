
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/glass_card.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() => _loading = false);
    if (mounted) context.go('/pick-location');
  }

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
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Text(loc.t('login'), style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 16),
                      TextFormField(controller: _email, decoration: InputDecoration(labelText: loc.t('email')),
                        validator: (v)=> (v??'').contains('@')? null : 'Invalid email'),
                      const SizedBox(height: 12),
                      TextFormField(controller: _password, obscureText: true, decoration: InputDecoration(labelText: loc.t('password')),
                        validator: (v)=> (v??'').length >= 6? null : '6+ chars'),
                      const SizedBox(height: 16),
                      FilledButton.icon(onPressed: _loading? null : _login, icon: const Icon(Icons.login), label: _loading? const SizedBox(width:18,height:18,child:CircularProgressIndicator(strokeWidth:2)) : Text(loc.t('login')))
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
