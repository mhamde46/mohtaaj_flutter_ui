
import 'package:flutter/material.dart';
import '../../core/mock_repos.dart';
import '../../widgets/verified_badge.dart';
import '../../widgets/rating_stars.dart';

class ProfileViewScreen extends StatefulWidget {
  final String uid;
  const ProfileViewScreen({super.key, required this.uid});
  @override
  State<ProfileViewScreen> createState() => _ProfileViewScreenState();
}

class _ProfileViewScreenState extends State<ProfileViewScreen> {
  MockUser? user;
  bool loading = true;

  Future<void> load() async {
    user = await userRepo.byId(widget.uid);
    setState(()=> loading = false);
  }

  @override
  void initState() { super.initState(); load(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الملف الشخصي')),
      body: loading ? const Center(child:CircularProgressIndicator()) : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
              const SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Text(user!.name, style: Theme.of(context).textTheme.titleLarge), const SizedBox(width: 8), VerifiedBadge(verified: user!.verified)]),
                const SizedBox(height: 4),
                RatingStars(rating: user!.rating),
              ]),
            ],
          ),
          const SizedBox(height: 16),
          Row(children: [
            _StatChip(label: 'الصفقات', value: '${user!.deals}'),
            const SizedBox(width: 8),
            _StatChip(label: 'التقييم', value: user!.rating.toStringAsFixed(1)),
          ]),
          const SizedBox(height: 16),
          const Text('نبذة'),
          const SizedBox(height: 6),
          Text(user!.bio),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Chip(label: Row(mainAxisSize: MainAxisSize.min, children: [Text(label), const SizedBox(width: 8), Text(value, style: const TextStyle(fontWeight: FontWeight.bold))]));
  }
}
