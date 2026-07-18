import 'package:flutter/material.dart';

class Workslide5 extends StatelessWidget {
  Workslide5({super.key});

  final List<Map<String, String>> faqs = [
    {
      'q': 'Flutter คืออะไร?',
      'a': 'Flutter เป็น Framework สำหรับพัฒนาแอปมือถือ เว็บ และ Desktop'
    },
    {
      'q': 'Dart คืออะไร?',
      'a': 'Dart เป็นภาษาโปรแกรมที่ใช้พัฒนาแอปด้วย Flutter'
    },
    {
      'q': 'StatelessWidget คืออะไร?',
      'a': 'Widget ที่ข้อมูลภายในไม่สามารถเปลี่ยนแปลงได้'
    },
    {
      'q': 'StatefulWidget คืออะไร?',
      'a': 'Widget ที่สามารถเปลี่ยนแปลงข้อมูลและอัปเดตหน้าจอได้'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FAQ"),
      ),
      body: ListView(
        children: faqs.map((f) {
          return Card(
            child: ExpansionTile(
              leading: const Icon(Icons.help_outline),
              title: Text(
                f['q']!,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(f['a']!),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}