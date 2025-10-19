import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../screen/foodmenu.dart';

class FoodStorage {
  static const _key = 'foods_v1';

  static Future<List<FoodItem>> load() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getString(_key);
    if (raw == null) return [];
    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    return list.map(FoodItem.fromJson).toList();
  }

  static Future<void> save(List<FoodItem> foods) async {
    final sp = await SharedPreferences.getInstance();
    final raw = jsonEncode(foods.map((e) => e.toJson()).toList());
    await sp.setString(_key, raw);
  }

  static Future<void> clear() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_key);
  }
}
