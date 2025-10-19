import 'package:flutter/material.dart';
import '../services/storage.dart';
import 'foodmenu.dart';
import 'home.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  int _price = 0;
  FoodType _foodType = FoodType.singleDish;
  String _component = '';
  String _imageUrl = '';
  Foodpic _foodpic = Foodpic.menu1; // เลือกรูปจาก Dropdown

  Future<void> _saveAndGoHome() async {
    final item = FoodItem(
      name: _name,
      price: _price,
      type: _foodType,
      description: _component,
      imageUrl: _imageUrl.isNotEmpty ? _imageUrl : _foodpic.image,
    );

    final foods = await FoodStorage.load();
    foods.add(item);
    await FoodStorage.save(foods);

    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('บันทึก “${item.name}” สำเร็จ')));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เพิ่มเมนูอาหาร'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text('กรอกข้อมูลเมนูอาหาร',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 14),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'ชื่ออาหาร',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'กรุณากรอกชื่ออาหาร' : null,
                onSaved: (v) => _name = v!.trim(),
              ),
              const SizedBox(height: 12),

              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'ราคา (บาท)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'กรุณากรอกราคา';
                  if (int.tryParse(v) == null) return 'กรุณากรอกเป็นตัวเลข';
                  return null;
                },
                onSaved: (v) => _price = int.parse(v!),
              ),
              const SizedBox(height: 12),

              DropdownButtonFormField<FoodType>(
                value: _foodType,
                decoration: const InputDecoration(
                  labelText: 'ชนิดอาหาร',
                  border: OutlineInputBorder(),
                ),
                items: FoodType.values
                    .map((ft) => DropdownMenuItem(value: ft, child: Text(ft.ty)))
                    .toList(),
                onChanged: (val) => setState(() => _foodType = val!),
              ),
              const SizedBox(height: 12),

              // เลือกรูปสำเร็จรูป (โชว์ทั้งรูปและชื่อ)
              DropdownButtonFormField<Foodpic>(
                value: _foodpic,
                decoration: const InputDecoration(
                  labelText: 'เลือกรูปภาพอาหาร',
                  border: OutlineInputBorder(),
                ),
                items: Foodpic.values.map((pic) {
                  return DropdownMenuItem(
                    value: pic,
                    child: Row(
                      children: [
                        Image.network(
                          pic.image,
                          width: 28,
                          height: 28,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.image_not_supported),
                        ),
                        const SizedBox(width: 8),
                        Text(pic.namefood),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (val) => setState(() => _foodpic = val!),
              ),
              const SizedBox(height: 12),

              TextFormField(
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'ส่วนประกอบสำคัญ (ไม่บังคับ)',
                  border: OutlineInputBorder(),
                ),
                onSaved: (v) => _component = v?.trim() ?? '',
              ),
              const SizedBox(height: 12),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'ลิงก์รูปภาพ (ไม่บังคับ)',
                  hintText: 'https://.../image.jpg',
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => setState(() => _imageUrl = v.trim()),
                onSaved: (v) => _imageUrl = v?.trim() ?? '',
              ),
              const SizedBox(height: 10),

              // พรีวิวรูป (ถ้าใส่ลิงก์ใช้ลิงก์นั้น ไม่งั้นใช้รูปจาก dropdown)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    _imageUrl.isNotEmpty ? _imageUrl : _foodpic.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: Colors.black12,
                      alignment: Alignment.center,
                      child: const Text('โหลดรูปไม่ได้'),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    _saveAndGoHome();
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                ),
                child: const Text('บันทึก', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
