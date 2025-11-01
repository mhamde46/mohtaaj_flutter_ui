
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/glass_card.dart';

class PickLocationScreen extends StatefulWidget {
  const PickLocationScreen({super.key});
  @override
  State<PickLocationScreen> createState() => _PickLocationScreenState();
}

class _PickLocationScreenState extends State<PickLocationScreen> {
  String? _country;
  String? _city;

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
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Text('${loc.t('continue')} – الموقع', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: _country,
                      decoration: const InputDecoration(labelText: 'Country'),
                      items: const [
                        DropdownMenuItem(value: 'UK', child: Text('United Kingdom')),
                        DropdownMenuItem(value: 'SY', child: Text('Syria')),
                        DropdownMenuItem(value: 'EG', child: Text('Egypt')),
                      ],
                      onChanged: (v) => setState(() => _country = v),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(decoration: const InputDecoration(labelText: 'City'), onChanged: (v) => _city = v),
                    const SizedBox(height: 16),
                    FilledButton(onPressed: () => context.go('/feed'), child: Text(loc.t('continue')))
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
