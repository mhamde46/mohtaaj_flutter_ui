
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/mock_repos.dart';

class ItemListScreen extends StatefulWidget {
  const ItemListScreen({super.key});
  @override
  State<ItemListScreen> createState() => _ItemListScreenState();
}

class _ItemListScreenState extends State<ItemListScreen> {
  List<MockItem> items = [];
  bool loading = true;
  String q = '';
  String? category;
  final saved = <String>[];

  Future<void> load() async {
    setState(() => loading = true);
    items = await itemRepo.list(q: q, category: category);
    setState(() => loading = false);
  }

  @override
  void initState() { super.initState(); load(); }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 80),
        child: Column(
          children: [
            Row(children: [
              Expanded(child: TextField(
                onChanged: (v){ q = v; },
                onSubmitted: (_)=> load(),
                decoration: const InputDecoration(prefixIcon: Icon(Iconsax.search_normal), hintText: 'ابحث عن شيء…'),
              )),
              const SizedBox(width: 8),
              FilledButton.tonal(onPressed: () async {
                await showModalBottomSheet(context: context, showDragHandle: true, builder: (_) => _FiltersSheet(onApply: (c){ category = c; }));
                if (mounted) load();
              }, child: const Icon(Icons.tune))
            ]),
            Align(alignment: Alignment.centerRight, child: TextButton.icon(onPressed: () { saved.add(q); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم حفظ البحث'))); setState((){}); }, icon: const Icon(Icons.bookmark_border), label: const Text('حفظ هذا البحث'))),
            if (saved.isNotEmpty) SizedBox(
              height: 36,
              child: ListView.separated(scrollDirection: Axis.horizontal, itemBuilder: (_,i)=> Chip(label: Text(saved[i])), separatorBuilder: (_, __)=> const SizedBox(width: 6), itemCount: saved.length),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: loading ? const Center(child: CircularProgressIndicator()) : ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) {
                  final item = items[i];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => context.go('/item/${item.id}'),
                      child: Row(children: [
                        ClipRRect(borderRadius: BorderRadius.circular(14), child: SizedBox(width:110,height:110, child: item.imageUrl!=null? Image.network(item.imageUrl!, fit: BoxFit.cover) : const ColoredBox(color: Colors.black12))),
                        const SizedBox(width:12),
                        Expanded(child: Padding(
                          padding: const EdgeInsets.symmetric(vertical:12),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(item.title, style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height:4),
                            Text(item.city ?? '-', style: Theme.of(context).textTheme.bodySmall),
                            const SizedBox(height:6),
                            Row(children: [
                              const Icon(Icons.favorite, size: 16),
                              const SizedBox(width: 6),
                              Text('${item.favorites}'),
                              const Spacer(),
                              if (item.forSale) Container(padding: const EdgeInsets.symmetric(horizontal:10, vertical:6), decoration: BoxDecoration(color: Colors.black.withOpacity(0.06), borderRadius: BorderRadius.circular(12)), child: Text('£${item.price}'))
                            ]),
                          ]),
                        )),
                      ]),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Align(alignment: Alignment.bottomRight, child: FloatingActionButton.extended(onPressed: ()=> context.go('/item/new'), icon: const Icon(Icons.add), label: const Text('نشر')))
          ],
        ),
      ),
    );
  }
}

class _FiltersSheet extends StatefulWidget {
  final void Function(String? category) onApply;
  const _FiltersSheet({required this.onApply});

  @override
  State<_FiltersSheet> createState() => _FiltersSheetState();
}

class _FiltersSheetState extends State<_FiltersSheet> {
  String? cat;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('الفلاتر', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(value: cat, items: const [
          DropdownMenuItem(value: 'أثاث', child: Text('أثاث')),
          DropdownMenuItem(value: 'أجهزة', child: Text('أجهزة')),
          DropdownMenuItem(value: 'ملابس', child: Text('ملابس')),
          DropdownMenuItem(value: 'أخرى', child: Text('أخرى')),
        ], onChanged: (v)=> setState(()=> cat = v)),
        const SizedBox(height: 12),
        FilledButton(onPressed: () { widget.onApply(cat); Navigator.pop(context); }, child: const Text('تطبيق'))
      ]),
    );
  }
}
