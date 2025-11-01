
import 'package:flutter/material.dart';
import '../../core/mock_repos.dart';
import '../../widgets/verified_badge.dart';
import '../../widgets/rating_stars.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});
  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  MockUser? me;
  bool loading = true;

  Future<void> load() async {
    me = await userRepo.me();
    setState(()=> loading = false);
  }

  @override
  void initState() { super.initState(); load(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حسابي')),
      body: loading ? const Center(child:CircularProgressIndicator()) : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
              const SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Text(me!.name, style: Theme.of(context).textTheme.titleLarge), const SizedBox(width: 8), VerifiedBadge(verified: me!.verified)]),
                const SizedBox(height: 4),
                RatingStars(rating: me!.rating),
              ]),
              const Spacer(),
              OutlinedButton.icon(onPressed: (){}, icon: const Icon(Icons.photo_camera_outlined), label: const Text('تغيير الصورة')),
            ],
          ),
          const SizedBox(height: 16),
          Row(children: [
            _StatChip(label: 'الصفقات', value: '${me!.deals}'),
            const SizedBox(width: 8),
            _StatChip(label: 'النقاط', value: '230'),
            const SizedBox(width: 8),
            _StatChip(label: 'الشارات', value: '5'),
          ]),
          const SizedBox(height: 16),
          const Text('نبذة'),
          const SizedBox(height: 6),
          Text(me!.bio),
          const SizedBox(height: 16),
          const Divider(),
          ListTile(leading: const Icon(Icons.verified_user_outlined), title: const Text('الثقة والأمان'), subtitle: Text(me!.verified? 'موثق' : 'غير موثق'), trailing: TextButton(onPressed: (){}, child: const Text('توثيق الآن'))),
          ListTile(leading: const Icon(Icons.history), title: const Text('تاريخ العناصر المنشورة'), onTap: (){}),
          ListTile(leading: const Icon(Icons.settings), title: const Text('الإعدادات'), onTap: (){}),
          ListTile(leading: const Icon(Icons.logout), title: const Text('تسجيل الخروج'), onTap: (){}),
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
