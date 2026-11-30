import 'package:flutter/material.dart';

import '../models/planner_task.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key, required this.tasks});
  final List<PlannerTask> tasks;

  @override
  Widget build(BuildContext context) {
    final complete = tasks.where((task) => task.isDone).length;
    final totalMinutes = tasks.where((task) => task.isDone).fold<int>(0, (sum, task) => sum + task.minutes);
    final rate = tasks.isEmpty ? 0.0 : complete / tasks.length;
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    const sampleBars = [0.42, 0.72, 0.56, 0.88, 0.63, 0.36, 0.52];

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const Text('YOUR PROGRESS', style: TextStyle(letterSpacing: 1.4, fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF8E92A0))),
              const SizedBox(height: 8),
              const Text('Small wins\nadd up.', style: TextStyle(fontSize: 31, height: 1.08, letterSpacing: -.8, fontWeight: FontWeight.w800, color: Color(0xFF25283A))),
              const SizedBox(height: 9),
              const Text('A snapshot of your focus today.', style: TextStyle(fontSize: 13, color: Color(0xFF858A99))),
              const SizedBox(height: 22),
              Row(children: [
                Expanded(child: _MetricCard(icon: Icons.task_alt_rounded, color: const Color(0xFF6558D3), value: '$complete', label: 'Completed')),
                const SizedBox(width: 11),
                Expanded(child: _MetricCard(icon: Icons.timer_outlined, color: const Color(0xFF35A895), value: '${totalMinutes}m', label: 'Focused')),
              ]),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(19),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(21), border: Border.all(color: const Color(0xFFECEEF4))),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Today’s completion', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF303346))),
                  const SizedBox(height: 16),
                  Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text('${(rate * 100).round()}%', style: const TextStyle(fontSize: 29, fontWeight: FontWeight.w800, color: Color(0xFF6558D3))),
                    const Padding(padding: EdgeInsets.only(left: 6, bottom: 5), child: Text('of today’s tasks', style: TextStyle(fontSize: 12, color: Color(0xFF8A8E9D)))),
                  ]),
                  const SizedBox(height: 12),
                  ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: rate, minHeight: 8, backgroundColor: const Color(0xFFECEAFB), valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF6558D3)))),
                ]),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.fromLTRB(19, 18, 19, 15),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(21), border: Border.all(color: const Color(0xFFECEEF4))),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Weekly rhythm', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF303346))),
                  const SizedBox(height: 4),
                  const Text('Sample trend · replace with real history', style: TextStyle(fontSize: 10, color: Color(0xFF9A9EAA))),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 104,
                    child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: List.generate(days.length, (index) {
                      final isToday = index == DateTime.now().weekday - 1;
                      return Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                        AnimatedContainer(duration: const Duration(milliseconds: 240), height: 76 * sampleBars[index] + 8, width: 18, decoration: BoxDecoration(color: isToday ? const Color(0xFF6558D3) : const Color(0xFFE3E1F8), borderRadius: BorderRadius.circular(8))),
                        const SizedBox(height: 8),
                        Text(days[index], style: TextStyle(fontSize: 10, fontWeight: isToday ? FontWeight.w800 : FontWeight.w500, color: isToday ? const Color(0xFF6558D3) : const Color(0xFF9A9EAA))),
                      ]));
                    })),
                  ),
                ]),
              ),
              const SizedBox(height: 14),
              const Text('Insights are based on local demo data. Connect a backend or local storage to track real history.', style: TextStyle(fontSize: 10, height: 1.45, color: Color(0xFF9A9EAA))),
            ]),
          ),
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.icon, required this.color, required this.value, required this.label});
  final IconData icon;
  final Color color;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(19), border: Border.all(color: const Color(0xFFECEEF4))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 14),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF25283A))),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF8A8E9D))),
        ]),
      );
}
