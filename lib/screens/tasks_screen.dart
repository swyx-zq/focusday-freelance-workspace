import 'package:flutter/material.dart';

import '../models/planner_task.dart';
import '../widgets/task_tile.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key, required this.tasks, required this.onToggleTask, required this.onAddTask});

  final List<PlannerTask> tasks;
  final ValueChanged<String> onToggleTask;
  final VoidCallback onAddTask;

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String _filter = 'All';
  static const _filters = ['All', 'Open', 'Done'];

  @override
  Widget build(BuildContext context) {
    final visibleTasks = widget.tasks.where((task) => switch (_filter) {
          'Open' => !task.isDone,
          'Done' => task.isDone,
          _ => true,
        }).toList();
    final openCount = widget.tasks.where((task) => !task.isDone).length;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 26),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const Text('YOUR WORKSPACE', style: TextStyle(letterSpacing: 1.4, fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF8E92A0))),
              const SizedBox(height: 8),
              Row(children: [
                Expanded(
                  child: Text(
                    'All tasks',
                    style: TextStyle(
                      fontSize: 30,
                      letterSpacing: -.7,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF25283A),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: widget.onAddTask,
                  tooltip: 'Add task',
                  icon: const Icon(
                    Icons.add_circle_rounded,
                    size: 31,
                    color: Color(0xFF6558D3),
                  ),
                ),
              ]),
              const SizedBox(height: 4),
              Text('$openCount tasks left to complete', style: const TextStyle(color: Color(0xFF858A99), fontSize: 13)),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: const Color(0xFFEDEFF5), borderRadius: BorderRadius.circular(14)),
                child: Row(children: _filters.map((filter) {
                  final active = filter == _filter;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _filter = filter),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(color: active ? Colors.white : Colors.transparent, borderRadius: BorderRadius.circular(11), boxShadow: active ? const [BoxShadow(color: Color(0x12000000), blurRadius: 5, offset: Offset(0, 2))] : null),
                        child: Text(filter, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: active ? const Color(0xFF5144BD) : const Color(0xFF858A99))),
                      ),
                    ),
                  );
                }).toList()),
              ),
              const SizedBox(height: 18),
              if (visibleTasks.isEmpty)
                Container(padding: const EdgeInsets.all(24), alignment: Alignment.center, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: Text('No ${_filter.toLowerCase()} tasks yet.', style: const TextStyle(color: Color(0xFF858A99))))
              else
                ...visibleTasks.map((task) => TaskTile(task: task, onToggle: () => widget.onToggleTask(task.id))),
            ]),
          ),
        ),
      ],
    );
  }
}
