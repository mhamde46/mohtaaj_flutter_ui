
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/mock_repos.dart';
import '../../widgets/verified_badge.dart';
import '../../widgets/rating_stars.dart';
import '../payments/payment_sheet.dart';

class ItemDetailScreen extends StatefulWidget {
  final String id;
  const ItemDetailScreen({super.key, required this.id});
  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  MockItem? item;
  MockUser? owner;
  bool loading = true;

  Future<void> load() async {
    setState(() => loading = true);
    item = await itemRepo.byId(widget.id);
    if (item != null) owner = await userRepo.byId(item!.ownerId);
    setState(() => loading = false);
  }

  @override
  void initState() { super.initState(); load(); }

  @override
  Widget build(BuildContext context) {
    final isForSale = item?.forSale == true;
    return Scaffold(
      appBar: AppBar(title: Text(item?.title ?? 'تفاصيل')),
      floatingActionButton: loading ? null : isForSale ? FloatingActionButton.extended(
        onPressed: () async {
          final method = await showModalBottomSheet(context: context, showDragHandle: true, builder: (_) => PaymentSheet(price: item!.price!));
          if (method != null && mounted) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('طريقة الدفع: $method')));
          }
        },
        icon: const Icon(Icons.shopping_bag_outlined),
        label: const Text('شراء'),
      ) : FloatingActionButton.extended(
        onPressed: () => context.go('/chat/${item?.ownerId ?? '0'}'),
        icon: const Icon(Icons.chat),
        label: const Text('مراسلة'),
      ),
      body: loading ? const Center(child:CircularProgressIndicator()) : ListView(padding: const EdgeInsets.all(16), children: [
        ClipRRect(borderRadius: BorderRadius.circular(18), child: AspectRatio(aspectRatio:16/9, child: item?.imageUrl != null ? Image.network(item!.imageUrl!, fit:BoxFit.cover) : const ColoredBox(color:Colors.black12))),
        const SizedBox(height:16),
        Text(item!.title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height:8),
        Text(item!.description ?? ''),
        const SizedBox(height:16),
        // seller card
        Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Row(children: [
              Expanded(child: Text(owner?.name ?? '')),
              VerifiedBadge(verified: owner?.verified ?? false),
            ]),
            subtitle: Row(children: [
              RatingStars(rating: owner?.rating ?? 0),
              const SizedBox(width: 8),
              Text('${owner?.deals ?? 0} صفقات ناجحة'),
            ]),
            trailing: TextButton(
              onPressed: () => context.go('/user/${owner?.id ?? ''}'),
              child: const Text('عرض الملف'),
            ),
          ),
        ),
        const SizedBox(height:12),
        Row(children: [
          IconButton(onPressed: () async { await itemRepo.toggleFav(item!.id); setState((){}); }, icon: const Icon(Icons.favorite_border)),
          IconButton(onPressed: () => context.go('/item/${item!.id}/edit'), icon: const Icon(Icons.edit_note)),
          IconButton(onPressed: () async { await itemRepo.close(item!.id); if (mounted) context.pop(); }, icon: const Icon(Icons.lock))
        ]),
        if (isForSale) Padding(
          padding: const EdgeInsets.only(top:8),
          child: Align(alignment: Alignment.centerRight, child: Chip(label: Text('£${item!.price}'))),
        )
      ]),
    );
  }
}
