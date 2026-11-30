import 'package:flutter/material.dart';

import '../models/planner_task.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.tasks, required this.onToggleTask, required this.onAddTask});

  final List<PlannerTask> tasks;
  final ValueChanged<String> onToggleTask;
  final VoidCallback onAddTask;

  @override
  Widget build(BuildContext context) {
    final done = tasks.where((task) => task.isDone).length;
    final progress = tasks.isEmpty ? 0.0 : done / tasks.length;
    final date = DateTime.now();
    final weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(color: const Color(0xFF6558D3), borderRadius: BorderRadius.circular(13)),
                    child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 23),
                  ),
                  const SizedBox(width: 10),
                  const Text('focusday', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, letterSpacing: -0.5, color: Color(0xFF25283A))),
                  const Spacer(),
                  IconButton(
                    onPressed: onAddTask,
                    tooltip: 'Add task',
                    style: IconButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF55596A)),
                    icon: const Icon(Icons.add_rounded),
                  ),
                  const SizedBox(width: 7),
                  Container(
                    width: 38,
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: const Color(0xFFECEAFF), borderRadius: BorderRadius.circular(14)),
                    child: const Text('JD', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFF6558D3))),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Text('${weekdays[date.weekday - 1].toUpperCase()}  ·  ${months[date.month - 1].toUpperCase()} ${date.day}', style: const TextStyle(letterSpacing: 1.4, fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF8E92A0))),
              const SizedBox(height: 9),
              const Text('Make room for\nwhat matters.', style: TextStyle(fontSize: 32, height: 1.08, letterSpacing: -1.1, fontWeight: FontWeight.w800, color: Color(0xFF25283A))),
              const SizedBox(height: 9),
              const Text('A little progress adds up.', style: TextStyle(fontSize: 14, color: Color(0xFF858A99))),
              const SizedBox(height: 22),
              _DailyProgress(done: done, total: tasks.length, progress: progress),
              const SizedBox(height: 27),
              Row(
                children: [
                  const Expanded(child: Text("Today's focus", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF25283A)))),
                  Text('${tasks.length} tasks', style: const TextStyle(fontSize: 12, color: Color(0xFF9296A3))),
                ],
              ),
              const SizedBox(height: 13),
              if (tasks.isEmpty)
                _EmptyTasks(onAddTask: onAddTask)
              else
                ...tasks.take(4).map((task) => TaskTile(task: task, onToggle: () => onToggleTask(task.id))),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: onAddTask,
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Add a task'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF6558D3),
                  side: const BorderSide(color: Color(0xFFDCD9FA)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _DailyProgress extends StatelessWidget {
  const _DailyProgress({required this.done, required this.total, required this.progress});

  final int done;
  final int total;
  final double progress;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(19),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF6558D3), Color(0xFF887DE5)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(23),
          boxShadow: const [BoxShadow(color: Color(0x226558D3), blurRadius: 18, offset: Offset(0, 8))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(child: Text('Your day, in balance', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700))),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: .17), borderRadius: BorderRadius.circular(20)),
                  child: Row(children: const [Icon(Icons.auto_awesome_rounded, size: 13, color: Color(0xFFFFD993)), SizedBox(width: 5), Text('ON TRACK', style: TextStyle(color: Colors.white, fontSize: 9, letterSpacing: .8, fontWeight: FontWeight.w800))]),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('$done', style: const TextStyle(color: Colors.white, fontSize: 34, height: 1, fontWeight: FontWeight.w800)),
                Padding(padding: const EdgeInsets.only(left: 5, bottom: 3), child: Text('/ $total completed', style: const TextStyle(color: Color(0xFFDCD9FF), fontSize: 12))),
                const Spacer(),
                Text('${(progress * 100).round()}%', style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(value: progress, minHeight: 7, backgroundColor: Colors.white.withValues(alpha: .2), valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFD993))),
            ),
            const SizedBox(height: 11),
            const Text('You are building a steady rhythm.', style: TextStyle(color: Color(0xFFE6E3FF), fontSize: 11)),
          ],
        ),
      );
}

class _EmptyTasks extends StatelessWidget {
  const _EmptyTasks({required this.onAddTask});
  final VoidCallback onAddTask;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFECEEF4))),
        child: Column(children: [const Icon(Icons.wb_sunny_outlined, color: Color(0xFF6558D3), size: 27), const SizedBox(height: 9), const Text('A fresh start.', style: TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 5), const Text('Add one small task to begin.', style: TextStyle(color: Color(0xFF8A8E9D), fontSize: 12)), const SizedBox(height: 12), TextButton(onPressed: onAddTask, child: const Text('Create your first task'))]),
      );
}
