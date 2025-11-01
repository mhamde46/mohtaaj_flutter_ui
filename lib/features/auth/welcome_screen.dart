
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/glass_card.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return GradientScaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Text(loc.t('welcome_title'),
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(color: Colors.white),
                  textAlign: TextAlign.center),
              const SizedBox(height: 10),
              Text(loc.t('welcome_sub'),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                  textAlign: TextAlign.center),
              const Spacer(),
              GlassCard(child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    FilledButton.tonal(
                      onPressed: () => context.go('/login'),
                      child: Text(loc.t('login')),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
                      onPressed: () => context.go('/register'),
                      child: Text(loc.t('register')),
                    ),
                  ],
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}
