
import 'package:flutter/material.dart';

class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('طلبات (أبحث عن…)')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Card(child: ListTile(leading: const Icon(Icons.lightbulb_outline), title: const Text('أبحث عن كرسي مكتب'), subtitle: const Text('ضمن برادفورد – تبليغ عند توفر عروض'), trailing: const Icon(Icons.chevron_left))),
        const SizedBox(height:8),
        OutlinedButton.icon(onPressed: (){}, icon: const Icon(Icons.add), label: const Text('إنشاء طلب جديد'))
      ]),
    );
  }
}
