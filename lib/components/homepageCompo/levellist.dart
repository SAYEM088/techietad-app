import 'package:flutter/material.dart';

class LevelList extends StatelessWidget {
  const LevelList({super.key});

  @override
  Widget build(BuildContext context) {
    final levels = ["Beginner", "Intermediate", "Advanced", "Expert"];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(levels.length, (index) {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue[(index + 3) * 100],
              child: Text("${index + 1}"),
            ),
            title: Text(levels[index]),
            subtitle: const Text("Tap to explore challenges"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {},
          ),
        );
      }),
    );
  }
}