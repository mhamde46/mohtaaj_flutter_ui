
import 'package:flutter/material.dart';
import '../core/brand.dart';

class VerifiedBadge extends StatelessWidget {
  final bool verified;
  const VerifiedBadge({super.key, required this.verified});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(verified ? Icons.verified : Icons.verified_outlined,
          size: 18,
          color: verified ? Brand.success : Colors.grey),
        const SizedBox(width: 4),
        Text(verified ? 'موثق' : 'غير موثق',
          style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}
