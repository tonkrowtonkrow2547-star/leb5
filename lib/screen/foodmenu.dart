import 'package:flutter/material.dart';

/// ประเภทอาหาร
enum FoodType { singleDish, dessert, drink, snack }

extension FoodTypeName on FoodType {
  String get ty {
    switch (this) {
      case FoodType.singleDish: return 'อาหารจานหลัก';
      case FoodType.dessert:    return 'ของหวาน';
      case FoodType.drink:      return 'เครื่องดื่ม';
      case FoodType.snack:      return 'ของว่าง';
    }
  }
}

/// รูปสำเร็จรูปให้เลือกในฟอร์ม (มีชื่อ + ลิงก์รูป)
enum Foodpic {
  menu1('รูปที่ 1', 'https://cdn-icons-png.flaticon.com/512/3075/3075977.png'),
  menu2('รูปที่ 2', 'https://cdn-icons-png.flaticon.com/512/1046/1046784.png'),
  menu3('รูปที่ 3', 'https://cdn-icons-png.flaticon.com/512/2921/2921822.png'),
  menu4('รูปที่ 4', 'https://cdn-icons-png.flaticon.com/512/857/857681.png');

  final String namefood;
  final String image;
  const Foodpic(this.namefood, this.image);
}

/// โมเดลเมนูอาหาร
class FoodItem {
  final String name;
  final int price;
  final FoodType type;
  final String? description;
  final String? imageUrl;

  FoodItem({
    required this.name,
    required this.price,
    required this.type,
    this.description,
    this.imageUrl,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'price': price,
        'type': type.index,
        'description': description,
        'imageUrl': imageUrl,
      };

  static FoodItem fromJson(Map<String, dynamic> j) => FoodItem(
        name: j['name'] as String,
        price: j['price'] as int,
        type: FoodType.values[(j['type'] as int?) ?? 0],
        description: j['description'] as String?,
        imageUrl: j['imageUrl'] as String?,
      );
}

/// helper แสดง avatar รูป (ใช้ใน ListTile ต่าง ๆ)
Widget foodAvatar(String? url) {
  if (url == null || url.isEmpty) {
    return const CircleAvatar(child: Icon(Icons.restaurant));
  }
  return CircleAvatar(
    backgroundImage: NetworkImage(url),
    onBackgroundImageError: (_, __) {},
  );
}
