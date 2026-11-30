class ProjectAttachment {
  const ProjectAttachment({required this.name, required this.path, required this.size});

  final String name;
  final String path;
  final int size;

  Map<String, Object?> toJson() => {'name': name, 'path': path, 'size': size};

  factory ProjectAttachment.fromJson(Map<String, dynamic> json) => ProjectAttachment(
        name: json['name'] as String? ?? 'file',
        path: json['path'] as String? ?? '',
        size: json['size'] as int? ?? 0,
      );
}

class ProjectTask {
  const ProjectTask({required this.id, required this.title, this.isDone = false});

  final String id;
  final String title;
  final bool isDone;

  ProjectTask copyWith({bool? isDone}) => ProjectTask(id: id, title: title, isDone: isDone ?? this.isDone);
  Map<String, Object?> toJson() => {'id': id, 'title': title, 'isDone': isDone};
  factory ProjectTask.fromJson(Map<String, dynamic> json) => ProjectTask(
        id: json['id'] as String? ?? DateTime.now().microsecondsSinceEpoch.toString(),
        title: json['title'] as String? ?? '',
        isDone: json['isDone'] as bool? ?? false,
      );
}

class ClientProject {
  const ClientProject({
    required this.id,
    required this.name,
    required this.client,
    required this.budget,
    required this.currency,
    required this.dueDate,
    this.status = 'active',
    this.tasks = const [],
    this.attachments = const [],
  });

  final String id;
  final String name;
  final String client;
  final double budget;
  final String currency;
  final DateTime dueDate;
  final String status;
  final List<ProjectTask> tasks;
  final List<ProjectAttachment> attachments;

  double get progress => tasks.isEmpty ? 0 : tasks.where((task) => task.isDone).length / tasks.length;

  ClientProject copyWith({String? status, List<ProjectTask>? tasks, List<ProjectAttachment>? attachments}) => ClientProject(
        id: id,
        name: name,
        client: client,
        budget: budget,
        currency: currency,
        dueDate: dueDate,
        status: status ?? this.status,
        tasks: tasks ?? this.tasks,
        attachments: attachments ?? this.attachments,
      );

  Map<String, Object?> toJson() => {
        'id': id,
        'name': name,
        'client': client,
        'budget': budget,
        'currency': currency,
        'dueDate': dueDate.toIso8601String(),
        'status': status,
        'tasks': tasks.map((task) => task.toJson()).toList(),
        'attachments': attachments.map((file) => file.toJson()).toList(),
      };

  factory ClientProject.fromJson(Map<String, dynamic> json) => ClientProject(
        id: json['id'] as String? ?? DateTime.now().microsecondsSinceEpoch.toString(),
        name: json['name'] as String? ?? '',
        client: json['client'] as String? ?? '',
        budget: (json['budget'] as num?)?.toDouble() ?? 0,
        currency: json['currency'] as String? ?? 'CNY',
        dueDate: DateTime.tryParse(json['dueDate'] as String? ?? '') ?? DateTime.now(),
        status: json['status'] as String? ?? 'active',
        tasks: (json['tasks'] as List? ?? []).whereType<Map>().map((item) => ProjectTask.fromJson(Map<String, dynamic>.from(item))).toList(),
        attachments: (json['attachments'] as List? ?? []).whereType<Map>().map((item) => ProjectAttachment.fromJson(Map<String, dynamic>.from(item))).toList(),
      );
}

List<ClientProject> sampleProjects() => [
      ClientProject(
        id: 'sample-brand', name: 'Brand refresh website', client: 'Northstar Studio', budget: 6800,
        currency: 'CNY', dueDate: DateTime.now().add(const Duration(days: 12)),
        tasks: const [
          ProjectTask(id: 'a', title: 'Confirm sitemap', isDone: true),
          ProjectTask(id: 'b', title: 'Design landing page'),
          ProjectTask(id: 'c', title: 'Build responsive pages'),
        ],
      ),
      ClientProject(
        id: 'sample-shop', name: 'Summer product campaign', client: 'Mori Living', budget: 3200,
        currency: 'CNY', dueDate: DateTime.now().add(const Duration(days: 5)),
        tasks: const [ProjectTask(id: 'd', title: 'Create key visual', isDone: true), ProjectTask(id: 'e', title: 'Export social formats')],
      ),
      ClientProject(
        id: 'sample-app', name: 'MVP mobile app', client: 'Independent', budget: 12000,
        currency: 'CNY', dueDate: DateTime.now().subtract(const Duration(days: 2)), status: 'completed',
        tasks: const [ProjectTask(id: 'f', title: 'Prototype flows', isDone: true), ProjectTask(id: 'g', title: 'Ship beta', isDone: true)],
      ),
    ];
