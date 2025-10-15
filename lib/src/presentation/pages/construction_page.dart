import 'package:flutter/material.dart';

class ConstructionPage extends StatelessWidget {
  final String title;
  const ConstructionPage({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text('En construcción 🏗️', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
