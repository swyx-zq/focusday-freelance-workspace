class PlannerTask {
  const PlannerTask({
    required this.id,
    required this.title,
    required this.category,
    required this.minutes,
    this.isDone = false,
  });

  final String id;
  final String title;
  final String category;
  final int minutes;
  final bool isDone;

  PlannerTask copyWith({bool? isDone}) => PlannerTask(
        id: id,
        title: title,
        category: category,
        minutes: minutes,
        isDone: isDone ?? this.isDone,
      );
}

List<PlannerTask> demoTasks() => const [
      PlannerTask(id: '1', title: 'Review the new app flow', category: 'Product', minutes: 25),
      PlannerTask(id: '2', title: 'Fix onboarding edge cases', category: 'Development', minutes: 45),
      PlannerTask(id: '3', title: 'Prepare sprint notes', category: 'Planning', minutes: 20, isDone: true),
      PlannerTask(id: '4', title: 'Reply to project feedback', category: 'Communication', minutes: 15),
      PlannerTask(id: '5', title: 'Take a screen break', category: 'Wellbeing', minutes: 10, isDone: true),
    ];
