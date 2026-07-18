import 'package:flutter/material.dart';

class Workslide2 extends StatelessWidget {
  Workslide2({super.key});

  final List<Map<String, dynamic>> products = [
    {'name': 'iPhone 16', 'price': 35900},
    {'name': 'Samsung S25', 'price': 32900},
    {'name': 'iPad Air', 'price': 24900},
    {'name': 'MacBook Air', 'price': 39900},
    {'name': 'AirPods Pro', 'price': 8990},
    {'name': 'Apple Watch', 'price': 15900},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Grid"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, i) {
          final p = products[i];

          return Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Container(
                    color: Colors.purple.shade50,
                    child: const Icon(
                      Icons.image,
                      size: 48,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    p['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 8,
                    bottom: 8,
                  ),
                  child: Text(
                    '฿${p['price']}',
                    style: const TextStyle(
                      color: Colors.green,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}