import 'package:flutter/material.dart';

class Workslide3 extends StatefulWidget {
  const Workslide3({super.key});

  @override
  State<Workslide3> createState() => _Workslide3State();
}

class _Workslide3State extends State<Workslide3> {
  List<String> todos = [
    "ทำการบ้าน",
    "อ่านหนังสือ",
    "ซื้อของ",
    "ออกกำลังกาย",
    "เข้านอน",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo List"),
      ),
      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, i) {
          final item = todos[i];

          return Dismissible(
            key: ValueKey(item),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(
                Icons.delete,
                color: Colors.white,
              ),
            ),
            onDismissed: (_) {
              setState(() {
                todos.removeAt(i);
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('ลบ "$item"'),
                ),
              );
            },
            child: ListTile(
              title: Text(item),
            ),
          );
        },
      ),
    );
  }
}