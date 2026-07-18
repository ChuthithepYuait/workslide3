import 'package:flutter/material.dart';

class Workslide1 extends StatelessWidget {
  Workslide1({super.key});

  final List<Map<String, dynamic>> messages = [
    {'text': 'สวัสดี', 'isMe': true},
    {'text': 'หวัดดี', 'isMe': false},
    {'text': 'กินข้าวหรือยัง', 'isMe': true},
    {'text': 'เรียบร้อยแล้ว', 'isMe': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chat"),
      ),
      body: ListView.builder(
        itemCount: messages.length,
        itemBuilder: (context, i) {
          final m = messages[i];
          final isMe = m['isMe'] as bool;

          return Align(
            alignment:
                isMe ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isMe
                    ? Colors.blue.shade400
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                m['text'] as String,
                style: TextStyle(
                  color: isMe ? Colors.white : Colors.black,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}