import 'package:flutter/material.dart';

class ChipWidget extends StatelessWidget {
  final Color color;
  final IconData icon;
  final int value;
  final String label;
  const ChipWidget({super.key, required this.color, required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.deepOrangeAccent.withAlpha(40),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.deepOrangeAccent.withAlpha(80)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.purple),
          SizedBox(width: 8),
          Text("HP"),
          Text(value.toString(), style: const TextStyle(fontWeight: .bold)),
        ],
      ),
    );
  }
}
