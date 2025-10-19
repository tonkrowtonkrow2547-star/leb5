import 'package:flutter/material.dart';
import '../services/storage.dart';
import 'foodmenu.dart';
import 'addform.dart';
import 'detail.dart';

class ItemPage extends StatefulWidget {
  const ItemPage({super.key});
  @override
  State<ItemPage> createState() => _ItemState();
}

class _ItemState extends State<ItemPage> {
  List<FoodItem> foods = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    foods = await FoodStorage.load();
    setState(() {});
  }

  Future<void> _add(FoodItem item) async {
    setState(() => foods.add(item));
    await FoodStorage.save(foods);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการเมนูทั้งหมด'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('เมนูทั้งหมด',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),

            Expanded(
              child: ListView.builder(
                itemCount: foods.length,
                itemBuilder: (context, index) {
                  final food = foods[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: Hero(
                        tag: 'food:${food.name}',
                        child: foodAvatar(food.imageUrl),
                      ),
                      title: Text('${food.name} (${food.type.ty})'),
                      subtitle: Text(
                        'ราคา ${food.price} บาท'
                        '${(food.description ?? '').isEmpty ? '' : '\n${food.description}'}',
                      ),
                      isThreeLine: (food.description ?? '').isNotEmpty,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FoodDetailPage(food: food),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              width: 100,
              height: 80,
              child: IconButton(
                icon: const Icon(Icons.add, size: 40, color: Colors.amber),
                onPressed: () async {
                  final added = await Navigator.push<FoodItem>(
                    context,
                    MaterialPageRoute(builder: (_) => const AddForm()),
                  );
                  if (added != null) await _add(added);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
