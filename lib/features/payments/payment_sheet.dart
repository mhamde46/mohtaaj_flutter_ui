
import 'package:flutter/material.dart';

class PaymentSheet extends StatelessWidget {
  final num price;
  const PaymentSheet({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            const Icon(Icons.lock_outline, size: 18),
            const SizedBox(width: 6),
            Text('الدفع آمن', style: Theme.of(context).textTheme.labelMedium),
            const Spacer(),
            Text('£$price', style: Theme.of(context).textTheme.titleMedium),
          ]),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.wallet),
            title: const Text('محفظة ليرة (Layra Pay)'),
            subtitle: const Text('الرصيد + رمز تحقق (placeholder)'),
            onTap: () { Navigator.pop(context, 'layra'); },
          ),
          ListTile(
            leading: const Icon(Icons.credit_card),
            title: const Text('بطاقة (Visa/Mastercard)'),
            subtitle: const Text('الدفع عبر بوابة آمنة (placeholder)'),
            onTap: () { Navigator.pop(context, 'card'); },
          ),
          ListTile(
            leading: const Icon(Icons.payments_outlined),
            title: const Text('نقدًا عند الاستلام'),
            subtitle: const Text('تنسيق مع البائع مباشرة'),
            onTap: () { Navigator.pop(context, 'cash'); },
          ),
        ],
      ),
    );
  }
}
