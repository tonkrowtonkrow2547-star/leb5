import 'package:flutter/material.dart';
import '../services/storage.dart';
import 'foodmenu.dart';
import 'addform.dart';
import 'item.dart';
import 'detail.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<FoodItem> _foods = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await FoodStorage.load();
    setState(() {
      _foods = data;
      _loading = false;
    });
  }

  Future<void> _add(FoodItem item) async {
    setState(() => _foods.add(item));
    await FoodStorage.save(_foods);
  }

  @override
  Widget build(BuildContext context) {
    final total = _foods.fold<int>(0, (s, f) => s + f.price);

    return Scaffold(
      appBar: AppBar(
        title: const Text('หน้าหลัก • เมนูอาหาร'),
        centerTitle: true,
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            tooltip: 'ดูรายการทั้งหมด',
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ItemPage()),
              );
            },
          )
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Card(
                    child: ListTile(
                      leading:
                          const CircleAvatar(child: Icon(Icons.restaurant_menu)),
                      title: Text('จำนวนเมนู: ${_foods.length} รายการ'),
                      subtitle: Text('ราคารวมประมาณ: $total บาท'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: _foods.isEmpty
                        ? const Center(
                            child: Text('ยังไม่มีเมนูอาหาร กดปุ่ม + เพื่อเพิ่ม'),
                          )
                        : ListView.builder(
                            itemCount: _foods.length,
                            itemBuilder: (_, i) {
                              final f = _foods[i];
                              return Card(
                                child: ListTile(
                                  leading: Hero(
                                    tag: 'food:${f.name}',
                                    child: foodAvatar(f.imageUrl),
                                  ),
                                  title: Text('${f.name} • ${f.type.ty}'),
                                  subtitle: Text(
                                    (f.description ?? '').isEmpty
                                        ? 'ราคา ${f.price} บาท'
                                        : 'ราคา ${f.price} บาท\n${f.description}',
                                  ),
                                  isThreeLine:
                                      (f.description ?? '').isNotEmpty,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            FoodDetailPage(food: f),
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add),
        onPressed: () async {
          final added = await Navigator.push<FoodItem>(
            context,
            MaterialPageRoute(builder: (_) => const AddForm()),
          );
          if (added != null) await _add(added);
        },
      ),
    );
  }
}
