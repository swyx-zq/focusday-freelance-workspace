import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/project.dart';
import '../models/workspace_controller.dart';

const _purple = Color(0xFF6558D3);
const _ink = Color(0xFF25283A);

class WorkspaceScreen extends StatefulWidget {
  const WorkspaceScreen({super.key, required this.workspace});
  final WorkspaceController workspace;

  @override
  State<WorkspaceScreen> createState() => _WorkspaceScreenState();
}

class _WorkspaceScreenState extends State<WorkspaceScreen> {
  int _tab = 0;
  String _filter = 'all';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final pages = [
      _OverviewPage(
          workspace: widget.workspace,
          onOpenProjects: () => setState(() => _tab = 1),
          onOpenProject: _openProject,
          onAdd: _createProject,
          onShowGuide: _showGuide),
      _ProjectsPage(
          workspace: widget.workspace,
          filter: _filter,
          query: _query,
          onFilter: (value) => setState(() => _filter = value),
          onQuery: (value) => setState(() => _query = value),
          onOpen: _openProject,
          onAdd: _createProject),
      _FilesPage(
          workspace: widget.workspace,
          onOpen: _openProject,
          onRemove: _removeFile,
          onBrowseProjects: () => setState(() => _tab = 1)),
      _SettingsPage(workspace: widget.workspace),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: [
          NavigationDestination(
              icon: const Icon(Icons.space_dashboard_outlined),
              selectedIcon: const Icon(Icons.space_dashboard_rounded),
              label: s.get('today')),
          NavigationDestination(
              icon: const Icon(Icons.folder_outlined),
              selectedIcon: const Icon(Icons.folder_rounded),
              label: s.get('projects')),
          NavigationDestination(
              icon: const Icon(Icons.attach_file_rounded),
              label: s.get('files')),
          NavigationDestination(
              icon: const Icon(Icons.tune_rounded), label: s.get('settings')),
        ],
      ),
    );
  }

  void _openProject(ClientProject project) =>
      Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => ProjectDetailPage(
              workspace: widget.workspace,
              projectId: project.id,
              onRemoveFile: _removeFile)));

  Future<void> _createProject() async {
    final draft = await showDialog<_ProjectDraft>(
        context: context, builder: (_) => const _CreateProjectDialog());
    if (draft == null) return;
    await widget.workspace.addProject(
        name: draft.name,
        client: draft.client,
        budget: draft.budget,
        currency: draft.currency,
        dueDate: draft.dueDate);
  }

  void _showGuide() {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const DemoGuidePage()));
  }

  Future<void> _removeFile(String projectId, ProjectAttachment file) async {
    final s = AppStrings.of(context);
    final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(s.get('removeFileTitle')),
              content: Text(s.get('removeFileBody')),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(s.get('cancel'))),
                FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text(s.get('remove')))
              ],
            ));
    if (confirmed == true) await widget.workspace.removeFile(projectId, file);
  }
}

class _OverviewPage extends StatelessWidget {
  const _OverviewPage(
      {required this.workspace,
      required this.onOpenProjects,
      required this.onOpenProject,
      required this.onAdd,
      required this.onShowGuide});
  final WorkspaceController workspace;
  final VoidCallback onOpenProjects;
  final ValueChanged<ClientProject> onOpenProject;
  final VoidCallback onAdd;
  final VoidCallback onShowGuide;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final active =
        workspace.projects.where((p) => p.status != 'completed').toList();
    final openTasks = workspace.projects
        .fold<int>(0, (sum, p) => sum + p.tasks.where((t) => !t.isDone).length);
    final dueSoon = active
        .where((p) => p.dueDate.difference(DateTime.now()).inDays <= 7)
        .length;
    return CustomScrollView(slivers: [
      SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
          sliver: SliverList(
              delegate: SliverChildListDelegate([
            Row(children: [
              Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: _purple, borderRadius: BorderRadius.circular(14)),
                  child: const Icon(Icons.bolt_rounded, color: Colors.white)),
              const SizedBox(width: 11),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    const Text('focusday',
                        style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 17,
                            color: _ink)),
                    Text(s.get('workspace'),
                        style: const TextStyle(
                            color: Color(0xFF888D9D), fontSize: 11))
                  ])),
              IconButton.filledTonal(
                  onPressed: onAdd,
                  tooltip: s.get('addProject'),
                  icon: const Icon(Icons.add_rounded)),
            ]),
            const SizedBox(height: 30),
            Text(s.get('welcome'),
                style: const TextStyle(
                    fontSize: 30,
                    height: 1.12,
                    letterSpacing: -0.7,
                    fontWeight: FontWeight.w800,
                    color: _ink)),
            const SizedBox(height: 10),
            Text(s.get('subtitle'),
                style: const TextStyle(fontSize: 13, color: Color(0xFF858A99))),
            const SizedBox(height: 12),
            Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                    onPressed: onShowGuide,
                    icon: const Icon(Icons.route_rounded, size: 17),
                    label: Text(s.get('demoGuide')),
                    style: OutlinedButton.styleFrom(
                        foregroundColor: _purple,
                        side: const BorderSide(color: Color(0xFFDCD9FA)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13))))),
            const SizedBox(height: 22),
            Row(children: [
              Expanded(
                  child: _StatCard(
                      label: s.get('active'),
                      value: '${active.length}',
                      icon: Icons.work_outline_rounded,
                      tint: _purple)),
              const SizedBox(width: 10),
              Expanded(
                  child: _StatCard(
                      label: s.get('earned'),
                      value: '$openTasks',
                      icon: Icons.checklist_rounded,
                      tint: const Color(0xFF35A895))),
              const SizedBox(width: 10),
              Expanded(
                  child: _StatCard(
                      label: s.get('dueSoon'),
                      value: '$dueSoon',
                      icon: Icons.schedule_rounded,
                      tint: const Color(0xFFEA9A46))),
            ]),
            const SizedBox(height: 27),
            Row(children: [
              Expanded(
                  child: Text(s.get('yourProjects'),
                      style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 17,
                          color: _ink))),
              TextButton(
                  onPressed: onOpenProjects, child: Text(s.get('viewAll')))
            ]),
            const SizedBox(height: 5),
            if (workspace.projects.isEmpty)
              _EmptyState(
                  title: s.get('noProjects'),
                  body: s.get('startProject'),
                  action: s.get('addProject'),
                  onPressed: onAdd)
            else
              ...workspace.projects.take(3).map((p) =>
                  _ProjectCard(project: p, onTap: () => onOpenProject(p))),
          ])))
    ]);
  }
}

class DemoGuidePage extends StatelessWidget {
  const DemoGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final steps = [
      ('01', 'guideStep1Title', 'guideStep1Body', Icons.dashboard_rounded),
      ('02', 'guideStep2Title', 'guideStep2Body', Icons.checklist_rounded),
      ('03', 'guideStep3Title', 'guideStep3Body', Icons.search_rounded),
      ('04', 'guideStep4Title', 'guideStep4Body', Icons.attach_file_rounded),
      ('05', 'guideStep5Title', 'guideStep5Body', Icons.language_rounded),
    ];
    final highlights = [
      ('architecture', Icons.account_tree_outlined),
      ('persistence', Icons.storage_rounded),
      ('fileSafety', Icons.folder_copy_outlined),
      ('localization', Icons.translate_rounded),
      ('testing', Icons.verified_outlined),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(s.get('demoGuide'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [Color(0xFF6558D3), Color(0xFF887DE5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(22),
            ),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.play_circle_outline_rounded,
                  color: Color(0xFFFFD993), size: 27),
              const SizedBox(height: 12),
              Text(s.get('guideIntroTitle'),
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 21)),
              const SizedBox(height: 7),
              Text(s.get('guideIntroBody'),
                  style: const TextStyle(
                      color: Color(0xFFE9E6FF), height: 1.5, fontSize: 13)),
            ]),
          ),
          const SizedBox(height: 24),
          _SectionHeading(title: s.get('walkthrough')),
          const SizedBox(height: 8),
          ...steps.map((step) => Container(
                margin: const EdgeInsets.only(bottom: 9),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFECEEF4))),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: const Color(0xFFECEAFF),
                              borderRadius: BorderRadius.circular(12)),
                          child: Text(step.$1,
                              style: const TextStyle(
                                  color: _purple,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 11))),
                      const SizedBox(width: 12),
                      Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                            Text(s.get(step.$2),
                                style: const TextStyle(
                                    color: _ink,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13)),
                            const SizedBox(height: 4),
                            Text(s.get(step.$3),
                                style: const TextStyle(
                                    color: Color(0xFF858A99),
                                    height: 1.4,
                                    fontSize: 12)),
                          ])),
                      const SizedBox(width: 7),
                      Icon(step.$4, size: 19, color: _purple),
                    ]),
              )),
          const SizedBox(height: 16),
          _SectionHeading(title: s.get('technicalHighlights')),
          const SizedBox(height: 8),
          ...highlights.map((item) => ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                leading: CircleAvatar(
                    backgroundColor: const Color(0xFFECEAFF),
                    foregroundColor: _purple,
                    child: Icon(item.$2, size: 19)),
                title: Text(s.get('${item.$1}Title'),
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13)),
                subtitle: Text(s.get('${item.$1}Body'),
                    style: const TextStyle(
                        height: 1.4, fontSize: 11, color: Color(0xFF858A99))),
              )),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
                color: const Color(0xFFFFF5E8),
                borderRadius: BorderRadius.circular(15)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.info_outline_rounded,
                  color: Color(0xFFAE6E1D), size: 19),
              const SizedBox(width: 9),
              Expanded(
                  child: Text(s.get('demoBoundary'),
                      style: const TextStyle(
                          color: Color(0xFF765426),
                          fontSize: 11,
                          height: 1.45))),
            ]),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Text(title,
      style: const TextStyle(
          color: _ink, fontSize: 17, fontWeight: FontWeight.w800));
}

class _ProjectsPage extends StatelessWidget {
  const _ProjectsPage(
      {required this.workspace,
      required this.filter,
      required this.query,
      required this.onFilter,
      required this.onQuery,
      required this.onOpen,
      required this.onAdd});
  final WorkspaceController workspace;
  final String filter;
  final String query;
  final ValueChanged<String> onFilter;
  final ValueChanged<String> onQuery;
  final ValueChanged<ClientProject> onOpen;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final filtered = workspace.projects.where((p) {
      final matchesStatus = filter == 'all' ||
          (filter == 'active'
              ? p.status != 'completed'
              : p.status == 'completed');
      return matchesStatus &&
          '${p.name} ${p.client}'.toLowerCase().contains(query.toLowerCase());
    }).toList();
    return CustomScrollView(slivers: [
      SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
          sliver: SliverList(
              delegate: SliverChildListDelegate([
            Text(s.get('workspace').toUpperCase(),
                style: const TextStyle(
                    letterSpacing: 1.4,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF8E92A0))),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(
                  child: Text(s.get('allProjects'),
                      style: const TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.w800,
                          color: _ink))),
              IconButton(
                  onPressed: onAdd,
                  tooltip: s.get('addProject'),
                  icon: const Icon(Icons.add_circle_rounded,
                      color: _purple, size: 31))
            ]),
            const SizedBox(height: 13),
            TextField(
                onChanged: onQuery,
                decoration: InputDecoration(
                    hintText: s.get('searchProjects'),
                    prefixIcon: const Icon(Icons.search_rounded),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none))),
            const SizedBox(height: 14),
            Wrap(spacing: 8, children: [
              _FilterChip(
                  label: s.get('filterAll'),
                  selected: filter == 'all',
                  onTap: () => onFilter('all')),
              _FilterChip(
                  label: s.get('filterActive'),
                  selected: filter == 'active',
                  onTap: () => onFilter('active')),
              _FilterChip(
                  label: s.get('filterCompleted'),
                  selected: filter == 'completed',
                  onTap: () => onFilter('completed')),
            ]),
            const SizedBox(height: 14),
            if (filtered.isEmpty)
              _EmptyState(
                  title: s.get('noProjects'),
                  body: s.get('emptySearch'),
                  action: s.get('addProject'),
                  onPressed: onAdd)
            else
              ...filtered
                  .map((p) => _ProjectCard(project: p, onTap: () => onOpen(p))),
          ])))
    ]);
  }
}

class _FilesPage extends StatelessWidget {
  const _FilesPage(
      {required this.workspace,
      required this.onOpen,
      required this.onRemove,
      required this.onBrowseProjects});
  final WorkspaceController workspace;
  final ValueChanged<ClientProject> onOpen;
  final Future<void> Function(String, ProjectAttachment) onRemove;
  final VoidCallback onBrowseProjects;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final List<(ClientProject, ProjectAttachment)> files = [];
    for (final project in workspace.projects) {
      for (final file in project.attachments) {
        files.add((project, file));
      }
    }
    return CustomScrollView(slivers: [
      SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
          sliver: SliverList(
              delegate: SliverChildListDelegate([
            Text(s.get('files').toUpperCase(),
                style: const TextStyle(
                    letterSpacing: 1.4,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF8E92A0))),
            const SizedBox(height: 8),
            Text(s.get('allFiles'),
                style: const TextStyle(
                    fontSize: 29, fontWeight: FontWeight.w800, color: _ink)),
            const SizedBox(height: 8),
            Text(s.get('storageNote'),
                style: const TextStyle(fontSize: 12, color: Color(0xFF858A99))),
            const SizedBox(height: 20),
            if (files.isEmpty)
              _EmptyState(
                  title: s.get('emptyFiles'),
                  body: s.get('fileTypes'),
                  action: s.get('projects'),
                  onPressed: onBrowseProjects),
            ...files.map((item) => Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 9),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(17),
                    side: const BorderSide(color: Color(0xFFECEEF4))),
                child: ListTile(
                  onTap: () => onOpen(item.$1),
                  leading: _FileIcon(name: item.$2.name),
                  title: Text(item.$2.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(
                      '${item.$1.name} · ${_sizeLabel(item.$2.size)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  trailing: IconButton(
                      tooltip: s.get('remove'),
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => onRemove(item.$1.id, item.$2)),
                ))),
          ])))
    ]);
  }
}

class _SettingsPage extends StatelessWidget {
  const _SettingsPage({required this.workspace});
  final WorkspaceController workspace;
  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return ListView(
        padding: const EdgeInsets.fromLTRB(22, 20, 22, 30),
        children: [
          Text(s.get('settings').toUpperCase(),
              style: const TextStyle(
                  letterSpacing: 1.4,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF8E92A0))),
          const SizedBox(height: 8),
          Text(s.get('preferences'),
              style: const TextStyle(
                  fontSize: 29, fontWeight: FontWeight.w800, color: _ink)),
          const SizedBox(height: 20),
          Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: const BorderSide(color: Color(0xFFECEEF4))),
              child: Column(children: [
                ListTile(
                    leading: const Icon(Icons.language_rounded, color: _purple),
                    title: Text(s.get('language'),
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(s.get('languageHint'))),
                RadioListTile<String>(
                    value: 'zh',
                    groupValue: workspace.locale.languageCode,
                    title: Text(s.get('chinese')),
                    onChanged: (value) {
                      if (value != null) workspace.setLanguage(value);
                    }),
                RadioListTile<String>(
                    value: 'en',
                    groupValue: workspace.locale.languageCode,
                    title: Text(s.get('english')),
                    onChanged: (value) {
                      if (value != null) workspace.setLanguage(value);
                    }),
              ])),
          const SizedBox(height: 14),
          Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                  color: const Color(0xFFEDEBFF),
                  borderRadius: BorderRadius.circular(17)),
              child:
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.info_outline_rounded, color: _purple),
                const SizedBox(width: 10),
                Expanded(
                    child: Text(s.get('privacyNote'),
                        style: const TextStyle(
                            color: Color(0xFF56516F),
                            height: 1.45,
                            fontSize: 12)))
              ])),
          const SizedBox(height: 18),
          Center(
              child: Text('Focusday · Demo 1.1',
                  style: TextStyle(
                      color: Colors.blueGrey.shade300, fontSize: 11))),
        ]);
  }
}

class ProjectDetailPage extends StatefulWidget {
  const ProjectDetailPage(
      {super.key,
      required this.workspace,
      required this.projectId,
      required this.onRemoveFile});
  final WorkspaceController workspace;
  final String projectId;
  final Future<void> Function(String, ProjectAttachment) onRemoveFile;

  @override
  State<ProjectDetailPage> createState() => _ProjectDetailPageState();
}

class _ProjectDetailPageState extends State<ProjectDetailPage> {
  ClientProject? get project {
    for (final p in widget.workspace.projects) {
      if (p.id == widget.projectId) return p;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final p = project;
    if (p == null) {
      return Scaffold(
          appBar: AppBar(), body: Center(child: Text(s.get('projectMissing'))));
    }
    return Scaffold(
      appBar: AppBar(title: Text(s.get('projectDetails')), actions: [
        PopupMenuButton<String>(
            onSelected: (action) async {
              if (action == 'status') {
                await widget.workspace.toggleProjectStatus(p.id);
              }
              if (action == 'delete' && context.mounted) {
                final yes = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                            title: Text(s.get('deleteProject')),
                            content: Text(s.get('deleteProjectBody')),
                            actions: [
                              TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: Text(s.get('cancel'))),
                              FilledButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: Text(s.get('delete')))
                            ]));
                if (yes == true && context.mounted) {
                  await widget.workspace.deleteProject(p.id);
                  if (context.mounted) Navigator.pop(context);
                }
              }
            },
            itemBuilder: (_) => [
                  PopupMenuItem(
                      value: 'status',
                      child: Text(p.status == 'completed'
                          ? s.get('reopenProject')
                          : s.get('completeProject'))),
                  PopupMenuItem(
                      value: 'delete', child: Text(s.get('deleteProject')))
                ])
      ]),
      body: AnimatedBuilder(
          animation: widget.workspace,
          builder: (context, _) {
            final current = project;
            if (current == null) return const SizedBox.shrink();
            return ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
                children: [
                  Text(current.name,
                      style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: _ink)),
                  const SizedBox(height: 6),
                  Text('${s.get('client')}: ${current.client}',
                      style: const TextStyle(color: Color(0xFF858A99))),
                  const SizedBox(height: 17),
                  Container(
                      padding: const EdgeInsets.all(17),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: const Color(0xFFECEEF4))),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(children: [
                              Expanded(
                                  child: _InfoItem(
                                      label: s.get('budget'),
                                      value: s.money(
                                          current.budget, current.currency))),
                              Expanded(
                                  child: _InfoItem(
                                      label: s.get('deadline'),
                                      value: _dateLabel(
                                          current.dueDate, s.isChinese)))
                            ]),
                            const SizedBox(height: 18),
                            Row(children: [
                              Expanded(
                                  child: Text(s.get('progress'),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700))),
                              Text('${(current.progress * 100).round()}%',
                                  style: const TextStyle(
                                      color: _purple,
                                      fontWeight: FontWeight.w800))
                            ]),
                            const SizedBox(height: 8),
                            ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                    value: current.progress,
                                    minHeight: 7,
                                    backgroundColor: const Color(0xFFECEAFB),
                                    color: _purple)),
                          ])),
                  const SizedBox(height: 22),
                  Row(children: [
                    Expanded(
                        child: Text(s.get('tasks'),
                            style: const TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w800))),
                    TextButton.icon(
                        onPressed: () => _addTask(current),
                        icon: const Icon(Icons.add, size: 18),
                        label: Text(s.get('addTask')))
                  ]),
                  if (current.tasks.isEmpty)
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(s.get('noTasks'),
                            style: const TextStyle(color: Color(0xFF858A99))))
                  else
                    ...current.tasks.map((task) => Card(
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 7),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        child: CheckboxListTile(
                            value: task.isDone,
                            onChanged: (_) => widget.workspace
                                .toggleTask(current.id, task.id),
                            controlAffinity: ListTileControlAffinity.leading,
                            title: Text(task.title,
                                style: TextStyle(
                                    decoration: task.isDone
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color:
                                        task.isDone ? Colors.blueGrey : _ink)),
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 10)))),
                  const SizedBox(height: 16),
                  Row(children: [
                    Expanded(
                        child: Text(
                            '${s.get('attachments')} (${current.attachments.length})',
                            style: const TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w800))),
                    TextButton.icon(
                        onPressed: () => _addFiles(current.id),
                        icon: const Icon(Icons.upload_file_rounded, size: 18),
                        label: Text(s.get('addFiles')))
                  ]),
                  if (current.attachments.isEmpty)
                    Text(s.get('noFiles'),
                        style: const TextStyle(color: Color(0xFF858A99)))
                  else
                    ...current.attachments.map((file) => Card(
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 7),
                        child: ListTile(
                            leading: _FileIcon(name: file.name),
                            title: Text(file.name,
                                maxLines: 1, overflow: TextOverflow.ellipsis),
                            subtitle: Text(_sizeLabel(file.size)),
                            trailing: IconButton(
                                icon: const Icon(Icons.delete_outline_rounded),
                                tooltip: s.get('remove'),
                                onPressed: () =>
                                    widget.onRemoveFile(current.id, file))))),
                  const SizedBox(height: 10),
                  Text(s.get('storageNote'),
                      style: const TextStyle(
                          fontSize: 11, color: Color(0xFF9398A6))),
                ]);
          }),
    );
  }

  Future<void> _addTask(ClientProject p) async {
    final s = AppStrings.of(context);
    final text = TextEditingController();
    final title = await showDialog<String>(
        context: context,
        builder: (context) => AlertDialog(
                title: Text(s.get('addTask')),
                content: TextField(
                    controller: text,
                    autofocus: true,
                    decoration: InputDecoration(hintText: s.get('taskName'))),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(s.get('cancel'))),
                  FilledButton(
                      onPressed: () => Navigator.pop(context, text.text.trim()),
                      child: Text(s.get('add')))
                ]));
    if (title != null && title.isNotEmpty) {
      await widget.workspace.addTask(p.id, title);
    }
  }

  Future<void> _addFiles(String id) async {
    final s = AppStrings.of(context);
    try {
      final count = await widget.workspace.addFiles(id);
      if (!mounted) return;
      if (count > 0) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(s.count('filesAdded', count))));
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(s.get('fileError'))));
      }
    }
  }
}

class _CreateProjectDialog extends StatefulWidget {
  const _CreateProjectDialog();
  @override
  State<_CreateProjectDialog> createState() => _CreateProjectDialogState();
}

class _CreateProjectDialogState extends State<_CreateProjectDialog> {
  final _name = TextEditingController();
  final _client = TextEditingController();
  final _budget = TextEditingController();
  DateTime _dueDate = DateTime.now().add(const Duration(days: 14));
  String _currency = 'CNY';

  @override
  void dispose() {
    _name.dispose();
    _client.dispose();
    _budget.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return AlertDialog(
        title: Text(s.get('addProject')),
        content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
              controller: _name,
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: s.get('projectName'))),
          TextField(
              controller: _client,
              decoration: InputDecoration(labelText: s.get('clientName'))),
          Row(children: [
            Expanded(
                child: TextField(
                    controller: _budget,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration:
                        InputDecoration(labelText: s.get('budgetAmount')))),
            const SizedBox(width: 10),
            DropdownButton<String>(
                value: _currency,
                items: const [
                  DropdownMenuItem(value: 'CNY', child: Text('CNY ¥')),
                  DropdownMenuItem(value: 'USD', child: Text('USD \$')),
                  DropdownMenuItem(value: 'EUR', child: Text('EUR €'))
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _currency = value);
                })
          ]),
          const SizedBox(height: 10),
          Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                  onPressed: () async {
                    final result = await showDatePicker(
                        context: context,
                        initialDate: _dueDate,
                        firstDate: DateTime.now(),
                        lastDate:
                            DateTime.now().add(const Duration(days: 3650)),
                        helpText: s.get('selectDeadline'));
                    if (result != null) setState(() => _dueDate = result);
                  },
                  icon: const Icon(Icons.calendar_month_rounded),
                  label: Text(
                      '${s.get('deadline')}: ${_dateLabel(_dueDate, s.isChinese)}'))),
        ])),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(s.get('cancel'))),
          FilledButton(
              onPressed: () {
                final amount = double.tryParse(_budget.text.trim());
                if (_name.text.trim().isEmpty ||
                    _client.text.trim().isEmpty ||
                    amount == null ||
                    amount < 0) {
                  return;
                }
                Navigator.pop(
                    context,
                    _ProjectDraft(
                        _name.text, _client.text, amount, _currency, _dueDate));
              },
              child: Text(s.get('create')))
        ]);
  }
}

class _ProjectDraft {
  const _ProjectDraft(
      this.name, this.client, this.budget, this.currency, this.dueDate);
  final String name, client, currency;
  final double budget;
  final DateTime dueDate;
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project, required this.onTap});
  final ClientProject project;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Card(
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 10),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFECEEF4))),
        child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onTap,
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(
                            child: Text(project.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15,
                                    color: _ink))),
                        _StatusPill(status: project.status)
                      ]),
                      const SizedBox(height: 5),
                      Text(project.client,
                          style: const TextStyle(
                              color: Color(0xFF858A99), fontSize: 12)),
                      const SizedBox(height: 14),
                      Row(children: [
                        Expanded(
                            child: Text(
                                s.money(project.budget, project.currency),
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700))),
                        Text(
                            '${s.get('due')}: ${_dateLabel(project.dueDate, s.isChinese)}',
                            style: const TextStyle(
                                fontSize: 11, color: Color(0xFF858A99)))
                      ]),
                      const SizedBox(height: 12),
                      Row(children: [
                        Expanded(
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                    value: project.progress,
                                    minHeight: 5,
                                    backgroundColor: const Color(0xFFECEAFB),
                                    color: _purple))),
                        const SizedBox(width: 10),
                        Text('${(project.progress * 100).round()}%',
                            style: const TextStyle(
                                fontSize: 11,
                                color: _purple,
                                fontWeight: FontWeight.w800))
                      ]),
                      const SizedBox(height: 10),
                      Row(children: [
                        const Icon(Icons.checklist_rounded,
                            size: 15, color: Color(0xFF9296A3)),
                        const SizedBox(width: 4),
                        Text(s.count('totalTasks', project.tasks.length),
                            style: const TextStyle(
                                fontSize: 11, color: Color(0xFF858A99))),
                        const SizedBox(width: 14),
                        const Icon(Icons.attach_file_rounded,
                            size: 14, color: Color(0xFF9296A3)),
                        const SizedBox(width: 3),
                        Text('${project.attachments.length}',
                            style: const TextStyle(
                                fontSize: 11, color: Color(0xFF858A99)))
                      ]),
                    ]))));
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard(
      {required this.label,
      required this.value,
      required this.icon,
      required this.tint});
  final String label, value;
  final IconData icon;
  final Color tint;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: const Color(0xFFECEEF4))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: tint, size: 18),
          const SizedBox(height: 12),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w800, fontSize: 21, color: _ink)),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10, color: Color(0xFF858A99)),
          ),
        ]),
      );
}

class _InfoItem extends StatelessWidget {
  const _InfoItem({required this.label, required this.value});
  final String label, value;
  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: const TextStyle(color: Color(0xFF858A99), fontSize: 11)),
        const SizedBox(height: 5),
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.w800, fontSize: 15, color: _ink))
      ]);
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});
  final String status;
  @override
  Widget build(BuildContext context) {
    final done = status == 'completed';
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
            color: done ? const Color(0xFFE9F6F2) : const Color(0xFFECEAFF),
            borderRadius: BorderRadius.circular(20)),
        child: Text(
            AppStrings.of(context).get(done ? 'completed' : 'inProgress'),
            style: TextStyle(
                color: done ? const Color(0xFF268A70) : _purple,
                fontSize: 10,
                fontWeight: FontWeight.w700)));
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip(
      {required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: const Color(0xFFEAE8FF),
      labelStyle: TextStyle(
          color: selected ? _purple : const Color(0xFF777C8C),
          fontWeight: FontWeight.w700,
          fontSize: 12));
}

class _EmptyState extends StatelessWidget {
  const _EmptyState(
      {required this.title,
      required this.body,
      required this.action,
      required this.onPressed});
  final String title, body, action;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFECEEF4))),
      child: Column(children: [
        const Icon(Icons.inbox_rounded, size: 29, color: _purple),
        const SizedBox(height: 9),
        Text(title,
            style: const TextStyle(fontWeight: FontWeight.w800, color: _ink)),
        const SizedBox(height: 5),
        Text(body,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF858A99), fontSize: 12)),
        const SizedBox(height: 11),
        TextButton(onPressed: onPressed, child: Text(action))
      ]));
}

class _FileIcon extends StatelessWidget {
  const _FileIcon({required this.name});
  final String name;
  @override
  Widget build(BuildContext context) {
    final ext = name.split('.').last.toLowerCase();
    final icon = ['png', 'jpg', 'jpeg', 'webp'].contains(ext)
        ? Icons.image_outlined
        : ext == 'pdf'
            ? Icons.picture_as_pdf_outlined
            : Icons.insert_drive_file_outlined;
    return CircleAvatar(
        backgroundColor: const Color(0xFFECEAFF),
        foregroundColor: _purple,
        child: Icon(icon));
  }
}

String _sizeLabel(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}

String _dateLabel(DateTime date, bool chinese) => chinese
    ? '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}'
    : '${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}/${date.year}';
