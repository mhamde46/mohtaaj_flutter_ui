
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/mock_repos.dart';

class ItemFormScreen extends StatefulWidget {
  final String? id;
  const ItemFormScreen({super.key, this.id});
  @override
  State<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends State<ItemFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _desc = TextEditingController();
  String? _category;
  bool _saving = false;
  bool _forSale = false;
  final _price = TextEditingController();

  Future<void> _loadIfEdit() async {
    if (widget.id == null) return;
    final it = await itemRepo.byId(widget.id!);
    if (it != null) {
      _title.text = it.title;
      _desc.text = it.description ?? '';
      _category = it.category;
      _forSale = it.forSale;
      _price.text = it.price?.toString() ?? '';
    }
  }

  @override
  void initState() { super.initState(); _loadIfEdit(); }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await itemRepo.create(title: _title.text, description: _desc.text, category: _category, forSale: _forSale, price: _forSale? num.tryParse(_price.text) : null);
    setState(() => _saving = false);
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.id == null ? 'إضافة عنصر' : 'تعديل عنصر')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(children: [
            TextFormField(controller: _title, decoration: const InputDecoration(labelText: 'العنوان'), validator: (v) => v!.isEmpty ? 'مطلوب' : null),
            const SizedBox(height:12),
            DropdownButtonFormField<String>(value: _category, items: const [DropdownMenuItem(value: 'أثاث', child:Text('أثاث')), DropdownMenuItem(value: 'أجهزة', child:Text('أجهزة')), DropdownMenuItem(value: 'ملابس', child:Text('ملابس')), DropdownMenuItem(value: 'أخرى', child:Text('أخرى'))], decoration: const InputDecoration(labelText: 'التصنيف'), onChanged: (v) => setState(() => _category = v)),
            const SizedBox(height:12),
            SwitchListTile(value: _forSale, onChanged: (v)=> setState(()=> _forSale = v), title: const Text('هذا العنصر للبيع؟')),
            if (_forSale) TextFormField(controller: _price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'السعر (GBP)'), validator: (v){ if(!_forSale) return null; final n = num.tryParse(v??''); return (n==null || n<=0) ? 'سعر غير صالح' : null; }),
            const SizedBox(height:12),
            TextFormField(controller: _desc, maxLines:4, decoration: const InputDecoration(labelText: 'الوصف')),
            const SizedBox(height:20),
            FilledButton(onPressed: _saving ? null : _save, child: _saving ? const SizedBox(width:16,height:16,child:CircularProgressIndicator(strokeWidth:2)) : Text(widget.id == null ? 'نشر' : 'حفظ'))
          ]),
        ),
      ),
    );
  }
}
