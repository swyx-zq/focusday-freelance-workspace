import 'package:flutter/material.dart';

import '../models/planner_task.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task, required this.onToggle});

  final PlannerTask task;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final accent = _categoryColor(task.category);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFECEEF4)),
      ),
      child: InkWell(
        onTap: onToggle,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  color: task.isDone ? const Color(0xFF6558D3) : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: task.isDone ? const Color(0xFF6558D3) : const Color(0xFFD6D9E3), width: 1.5),
                ),
                child: task.isDone ? const Icon(Icons.check_rounded, size: 17, color: Colors.white) : null,
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: TextStyle(
                        color: task.isDone ? const Color(0xFF9A9EAA) : const Color(0xFF25283A),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        decoration: task.isDone ? TextDecoration.lineThrough : null,
                        decorationColor: const Color(0xFF9A9EAA),
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        Container(width: 7, height: 7, decoration: BoxDecoration(color: accent, shape: BoxShape.circle)),
                        const SizedBox(width: 6),
                        Text(task.category, style: const TextStyle(color: Color(0xFF8A8E9D), fontSize: 11)),
                        const SizedBox(width: 10),
                        const Icon(Icons.schedule_rounded, size: 13, color: Color(0xFF9A9EAA)),
                        const SizedBox(width: 3),
                        Text('${task.minutes} min', style: const TextStyle(color: Color(0xFF9A9EAA), fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_horiz_rounded, color: Color(0xFFB4B7C2)),
            ],
          ),
        ),
      ),
    );
  }

  Color _categoryColor(String category) => switch (category) {
        'Development' => const Color(0xFF6558D3),
        'Product' => const Color(0xFF39A99A),
        'Planning' => const Color(0xFFFFA750),
        'Communication' => const Color(0xFF5E9CE6),
        _ => const Color(0xFFE07D9C),
      };
}
