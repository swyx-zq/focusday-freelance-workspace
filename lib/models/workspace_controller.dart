import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'project.dart';

class WorkspaceController extends ChangeNotifier {
  static const _projectsKey = 'workspace.projects.v1';
  static const _localeKey = 'workspace.locale.v1';

  List<ClientProject> projects = [];
  Locale locale = const Locale('zh', 'CN');
  bool isReady = false;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final language = prefs.getString(_localeKey);
    if (language != null) locale = _localeFor(language);
    final saved = prefs.getString(_projectsKey);
    if (saved == null) {
      projects = sampleProjects();
      await _save();
    } else {
      try {
        projects = (jsonDecode(saved) as List)
            .whereType<Map>()
            .map((item) =>
                ClientProject.fromJson(Map<String, dynamic>.from(item)))
            .toList();
      } catch (_) {
        projects = sampleProjects();
      }
    }
    isReady = true;
    notifyListeners();
  }

  Future<void> setLanguage(String languageCode) async {
    locale = _localeFor(languageCode);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, languageCode);
  }

  Future<void> addProject(
      {required String name,
      required String client,
      required double budget,
      required String currency,
      required DateTime dueDate}) async {
    projects = [
      ClientProject(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name.trim(),
        client: client.trim(),
        budget: budget,
        currency: currency,
        dueDate: dueDate,
      ),
      ...projects,
    ];
    await _changed();
  }

  Future<void> deleteProject(String id) async {
    final project = projects.where((item) => item.id == id).firstOrNull;
    if (project != null) {
      for (final attachment in project.attachments) {
        await _deleteStoredFile(attachment.path);
      }
    }
    projects = projects.where((item) => item.id != id).toList();
    await _changed();
  }

  Future<void> toggleProjectStatus(String id) async {
    projects = projects
        .map((project) => project.id == id
            ? project.copyWith(
                status: project.status == 'completed' ? 'active' : 'completed')
            : project)
        .toList();
    await _changed();
  }

  Future<void> addTask(String projectId, String title) async {
    _updateProject(
        projectId,
        (project) => project.copyWith(tasks: [
              ...project.tasks,
              ProjectTask(
                  id: DateTime.now().microsecondsSinceEpoch.toString(),
                  title: title.trim()),
            ]));
    await _changed();
  }

  Future<void> toggleTask(String projectId, String taskId) async {
    _updateProject(
        projectId,
        (project) => project.copyWith(
            tasks: project.tasks
                .map((task) => task.id == taskId
                    ? task.copyWith(isDone: !task.isDone)
                    : task)
                .toList()));
    await _changed();
  }

  Future<int> addFiles(String projectId) async {
    final result = await FilePicker.platform
        .pickFiles(allowMultiple: true, withData: false);
    if (result == null || result.files.isEmpty) return 0;
    final directory = await getApplicationDocumentsDirectory();
    final storage = Directory(
        '${directory.path}${Platform.pathSeparator}focusday_attachments');
    await storage.create(recursive: true);
    final additions = <ProjectAttachment>[];
    for (final picked in result.files) {
      final sourcePath = picked.path;
      if (sourcePath == null) continue;
      final source = File(sourcePath);
      if (!await source.exists()) continue;
      final safeName = picked.name.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
      final storedPath =
          '${storage.path}${Platform.pathSeparator}${DateTime.now().microsecondsSinceEpoch}_$safeName';
      final copied = await source.copy(storedPath);
      additions.add(ProjectAttachment(
          name: picked.name, path: copied.path, size: picked.size));
    }
    if (additions.isNotEmpty) {
      _updateProject(
          projectId,
          (project) => project
              .copyWith(attachments: [...project.attachments, ...additions]));
      await _changed();
    }
    return additions.length;
  }

  Future<void> removeFile(
      String projectId, ProjectAttachment attachment) async {
    await _deleteStoredFile(attachment.path);
    _updateProject(
        projectId,
        (project) => project.copyWith(
            attachments: project.attachments
                .where((file) => file.path != attachment.path)
                .toList()));
    await _changed();
  }

  void _updateProject(String id, ClientProject Function(ClientProject) update) {
    projects = projects
        .map((project) => project.id == id ? update(project) : project)
        .toList();
  }

  Future<void> _deleteStoredFile(String path) async {
    if (path.isEmpty) return;
    final directory = await getApplicationDocumentsDirectory();
    final root =
        '${directory.path}${Platform.pathSeparator}focusday_attachments${Platform.pathSeparator}';
    if (!path.startsWith(root)) return;
    final file = File(path);
    if (await file.exists()) await file.delete();
  }

  Future<void> _changed() async {
    notifyListeners();
    await _save();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_projectsKey,
        jsonEncode(projects.map((project) => project.toJson()).toList()));
  }

  Locale _localeFor(String languageCode) =>
      languageCode == 'zh' ? const Locale('zh', 'CN') : const Locale('en');
}
