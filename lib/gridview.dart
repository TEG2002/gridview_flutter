import 'package:flutter/material.dart';

class Mygridpage extends StatefulWidget {
  const Mygridpage({super.key});
  @override
  State<Mygridpage> createState() => _MygridpageState();
}

class _MygridpageState extends State<Mygridpage> {
  final items = List.generate(1000, (i) => 'Item ${i + 1}');
  final colors = const [
    Color(0xFFFFB6C1), // ชมพูพาสเทล
    Color(0xFFFFD1DC), // ชมพูอ่อน
    Color(0xFFC9B6FF), // ม่วงลาเวนเดอร์
    Color(0xFFB6E3FF), // ฟ้าเบบี้
    Color(0xFFFFF1B6), // เหลืองครีม
    Color(0xFFB6FFD9), // มินต์อ่อน
  ];
  final emojis = const ['🌸', '🍓', '🦄', '🧁', '🍡', '💖', '🌟', '🍩'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F8),
      appBar: AppBar(
        title: const Text(
          '🎀 My Grid 🎀',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF6B4E71),
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFFFFD1DC),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 1,
        ),
        itemCount: items.length,
        itemBuilder: (context, i) {
          final color = colors[i % colors.length];
          final emoji = emojis[i % emojis.length];
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.5),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$emoji เลือก ${items[i]} แล้วน้า~ $emoji'),
                    backgroundColor: color,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: color.withOpacity(0.4),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Text(emoji, style: const TextStyle(fontSize: 22)),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      items[i],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xFF6B4E71),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
