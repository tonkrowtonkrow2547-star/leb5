import 'package:flutter/material.dart';
import 'foodmenu.dart';

class FoodDetailPage extends StatelessWidget {
  final FoodItem food;
  const FoodDetailPage({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(food.name),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Hero(
            tag: 'food:${food.name}',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: (food.imageUrl == null || food.imageUrl!.isEmpty)
                    ? Container(
                        color: Colors.black12,
                        alignment: Alignment.center,
                        child: const Icon(Icons.restaurant, size: 48),
                      )
                    : Image.network(
                        food.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: Colors.black12,
                          alignment: Alignment.center,
                          child: const Text('โหลดรูปไม่ได้'),
                        ),
                      ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(food.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.category_outlined),
              const SizedBox(width: 8),
              Text(food.type.ty),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.attach_money_outlined),
              const SizedBox(width: 8),
              Text('ราคา ${food.price} บาท'),
            ],
          ),
          const SizedBox(height: 16),
          const Text('รายละเอียด/ส่วนประกอบ',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text((food.description ?? '').isEmpty ? '—' : food.description!,
              style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
