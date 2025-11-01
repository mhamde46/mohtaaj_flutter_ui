
import 'dart:async';
import 'package:collection/collection.dart';

class MockUser {
  final String id;
  final String name;
  final bool verified;
  final int deals;
  final double rating;
  final String city;
  final String bio;
  MockUser({required this.id, required this.name, required this.verified, required this.deals, required this.rating, required this.city, required this.bio});
}

class UserRepo {
  final Map<String, MockUser> _users = {
    'u0': MockUser(id:'u0', name:'Layra Official', verified:true, deals:128, rating:4.9, city:'لندن', bio:'حساب موثق.'),
    'u1': MockUser(id:'u1', name:'أحمد', verified:false, deals:12, rating:4.4, city:'برادفورد', bio:'أحب التبرع بالأثاث.'),
    'u2': MockUser(id:'u2', name:'سارة', verified:true, deals:40, rating:4.7, city:'ليدز', bio:'متطوعة.'),
  };

  Future<MockUser?> byId(String id) async {
    await Future.delayed(const Duration(milliseconds: 120));
    return _users[id];
  }

  Future<MockUser> me() async {
    await Future.delayed(const Duration(milliseconds: 120));
    return _users['u1']!; // pretend current user
  }
}

final userRepo = UserRepo();

class MockItem {
  final String id;
  final String title;
  final String? description;
  final String? imageUrl;
  final String? category;
  final String? city;
  final String ownerId;
  final bool forSale;
  final num? price;
  int favorites;
  bool closed;
  MockItem({
    required this.id,
    required this.title,
    this.description,
    this.imageUrl,
    this.category,
    this.city,
    required this.ownerId,
    this.forSale = false,
    this.price,
    this.favorites = 0,
    this.closed = false
  });
}

class ItemRepo {
  final List<MockItem> _items = List.generate(10, (i) => MockItem(
    id: '$i',
    title: i.isEven ? 'كرسي مكتب مريح' : 'هاتف قديم مستعمل',
    description: 'حالة جيدة جدًا، للتبرع أو البيع حسب المتاح.',
    city: i.isEven ? 'برادفورد' : 'ليدز',
    ownerId: i%2==0? 'u2':'u1',
    favorites: i*2,
    imageUrl: i.isEven ? 'https://picsum.photos/seed/$i/1000/700' : null,
    forSale: i%3==0,
    price: i%3==0 ? (10 + i) : null,
    category: i.isEven ? 'أثاث' : 'أجهزة'
  ));

  Future<List<MockItem>> list({String? q, String? category}) async {
    await Future.delayed(const Duration(milliseconds: 200));
    Iterable<MockItem> r = _items.where((e)=>!e.closed);
    if (q != null && q.isNotEmpty) {
      r = r.where((e)=> e.title.contains(q) || (e.description??'').contains(q));
    }
    if (category != null && category.isNotEmpty) {
      r = r.where((e)=> (e.category??'') == category);
    }
    return r.toList();
  }

  Future<MockItem?> byId(String id) async {
    await Future.delayed(const Duration(milliseconds: 120));
    return _items.firstWhereOrNull((e)=>e.id==id);
  }

  Future<MockItem> create({required String title, String? description, String? category, bool forSale=false, num? price}) async {
    final newItem = MockItem(id: DateTime.now().millisecondsSinceEpoch.toString(), title: title, description: description, category: category, city: 'برادفورد', ownerId: 'u1', forSale: forSale, price: price);
    _items.insert(0, newItem);
    await Future.delayed(const Duration(milliseconds: 150));
    return newItem;
  }

  Future<void> toggleFav(String id) async {
    final it = _items.firstWhere((e)=>e.id==id);
    it.favorites += 1;
    await Future.delayed(const Duration(milliseconds: 80));
  }

  Future<void> close(String id) async {
    final it = _items.firstWhere((e)=>e.id==id);
    it.closed = true;
    await Future.delayed(const Duration(milliseconds: 80));
  }
}

final itemRepo = ItemRepo();
