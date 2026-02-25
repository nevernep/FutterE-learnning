import 'package:flutter/material.dart';

class LessonTile extends StatelessWidget {
  final String title;
  final bool isCompleted;
  final VoidCallback onTap;

  const LessonTile({
    super.key,
    required this.title,
    required this.isCompleted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        isCompleted ? Icons.check_circle : Icons.play_circle,
        color: isCompleted ? Colors.green : Colors.blue,
      ),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
