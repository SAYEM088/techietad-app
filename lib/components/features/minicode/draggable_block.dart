import 'package:flutter/material.dart';

class DraggableBlock extends StatelessWidget {
  final String action;
  final Widget icon;
  final Color color;
  final bool isLogic; // New parameter to differentiate logic blocks

  const DraggableBlock({
    super.key,
    required this.action,
    required this.icon,
    required this.color,
    this.isLogic = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Draggable<String>(
        data: action,
        feedback: Material(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: isLogic
                ? Text(action, style: const TextStyle(fontSize: 16))
                : icon,
          ),
        ),
        childWhenDragging: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Opacity(
            opacity: 0.5,
            child: isLogic
                ? Text(action, style: const TextStyle(fontSize: 16))
                : icon,
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            border: Border.all(color: color),
            borderRadius: BorderRadius.circular(8),
          ),
          child: isLogic
              ? Text(action, style: const TextStyle(fontSize: 16))
              : icon,
        ),
      ),
    );
  }
}