import 'package:flutter/material.dart';

class AppStrings {
  const AppStrings(this.locale);

  final Locale locale;
  bool get isChinese => locale.languageCode == 'zh';

  static AppStrings of(BuildContext context) =>
      Localizations.of<AppStrings>(context, AppStrings)!;

  String get(String key) => (isChinese ? _zh : _en)[key] ?? key;
  String count(String key, int value) =>
      get(key).replaceAll('{count}', '$value');
  String money(double value, String currency) {
    final number = value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(2);
    return '$currency $number';
  }

  static const _en = <String, String>{
    'today': 'Overview',
    'projects': 'Projects',
    'files': 'Files',
    'workspace': 'Freelance workspace',
    'welcome': 'Make good work\nhappen, one step at a time.',
    'subtitle': 'Your projects, priorities and deliverables in one place.',
    'active': 'Active',
    'earned': 'Tasks left',
    'dueSoon': 'Due soon',
    'days': '{count} days',
    'yourProjects': 'Your projects',
    'viewAll': 'View all',
    'tasks': 'Tasks',
    'filesCount': 'Files',
    'progress': 'Progress',
    'due': 'Due',
    'client': 'Client',
    'budget': 'Budget',
    'status': 'Status',
    'addProject': 'New project',
    'projectName': 'Project name',
    'clientName': 'Client / company',
    'budgetAmount': 'Agreed budget',
    'currency': 'Currency',
    'deadline': 'Deadline',
    'cancel': 'Cancel',
    'create': 'Create project',
    'noProjects': 'No projects yet',
    'startProject': 'Add a project to organize your freelance work.',
    'allProjects': 'All projects',
    'filterActive': 'In progress',
    'filterCompleted': 'Completed',
    'filterAll': 'All',
    'addTask': 'Add task',
    'taskName': 'What needs to be done?',
    'add': 'Add',
    'markDone': 'Mark complete',
    'markOpen': 'Reopen task',
    'attachments': 'Attachments',
    'addFiles': 'Add files',
    'noFiles': 'No files attached',
    'filesHint':
        'Attach briefs, references and deliverables to keep project materials together.',
    'remove': 'Remove',
    'removeFileTitle': 'Remove this attachment?',
    'removeFileBody': 'The saved local copy will also be deleted.',
    'delete': 'Delete',
    'fileSaved': 'File saved on this device',
    'fileError': 'Could not add that file. Try another file.',
    'language': 'Language',
    'english': 'English',
    'chinese': '简体中文',
    'settings': 'Preferences',
    'overdue': 'Overdue',
    'completed': 'Completed',
    'inProgress': 'In progress',
    'upcoming': 'Upcoming',
    'tasksDone': '{count} tasks complete',
    'totalTasks': '{count} tasks',
    'storageNote': 'Attachments are stored on this device only.',
    'emptyFiles': 'No attachments yet',
    'fileTypes': 'Choose briefs, images, PDFs, or other project files.',
    'projectCreated': 'Project created',
    'taskAdded': 'Task added',
    'confirm': 'Confirm',
    'selectDeadline': 'Choose a deadline',
    'projectDetails': 'Project details',
    'noTasks': 'No tasks yet. Add the next action to get moving.',
    'more': 'More',
    'uploadLimit': 'Large files may use a lot of device storage.',
    'addAttachment': 'Attach file',
    'searchProjects': 'Search projects or clients',
    'emptySearch': 'Try another search or create your first project.',
    'allFiles': 'All files',
    'preferences': 'Preferences',
    'languageHint': 'Choose the language used throughout the workspace.',
    'privacyNote':
        'Projects and attachments are saved locally on this device. Files are copied into app storage; nothing is uploaded to a cloud service.',
    'projectMissing': 'This project is no longer available.',
    'deleteProject': 'Delete project',
    'deleteProjectBody':
        'The project and its saved attachment copies will be removed from this device.',
    'reopenProject': 'Reopen project',
    'completeProject': 'Mark as completed',
    'filesAdded': '{count} files added',
    'demoGuide': 'Demo tour & technical highlights',
    'guideIntroTitle': 'A quick tour of Focusday',
    'guideIntroBody':
        'Follow the workflow from project setup to delivery materials, then see the engineering decisions behind this personal demo.',
    'walkthrough': 'Suggested walkthrough',
    'guideStep1Title': 'Start from the overview',
    'guideStep1Body':
        'Scan active work, unfinished tasks and upcoming deadlines at a glance.',
    'guideStep2Title': 'Open a project and update progress',
    'guideStep2Body':
        'Toggle checklist items and show progress recalculating from task state.',
    'guideStep3Title': 'Create, search and filter work',
    'guideStep3Body':
        'Add a project with client, budget and due date; then find it by project or client name.',
    'guideStep4Title': 'Attach a project file',
    'guideStep4Body':
        'Import a brief or sample deliverable, inspect its name and size, then remove it safely.',
    'guideStep5Title': 'Switch languages and relaunch',
    'guideStep5Body':
        'Switch between Simplified Chinese and English, then restart to show saved preferences and project data.',
    'technicalHighlights': 'What this demo demonstrates',
    'architectureTitle': 'Separated UI and workspace state',
    'architectureBody':
        'Screens call a focused workspace controller; project models keep task and attachment data structured.',
    'persistenceTitle': 'Local persistence',
    'persistenceBody':
        'Project records and language preference are serialized and restored across launches.',
    'fileSafetyTitle': 'Scoped file lifecycle',
    'fileSafetyBody':
        'Picked files are copied into app-owned storage. Removal only deletes files inside that dedicated folder.',
    'localizationTitle': 'Chinese and English localization',
    'localizationBody':
        'App copy and platform material widgets resolve through locale-aware delegates.',
    'testingTitle': 'Widget-level regression checks',
    'testingBody':
        'Tests cover the workspace overview, project navigation and switching to English.',
    'demoBoundary':
        'Portfolio concept demo only: attachment files stay on this device. No cloud upload, account system, sync or real client results are represented.',
  };

  static const _zh = <String, String>{
    'today': '总览',
    'projects': '项目',
    'files': '文件',
    'workspace': '自由职业工作台',
    'welcome': '把好项目，一步步\n做成好成果。',
    'subtitle': '项目、优先事项和交付文件，集中管理。',
    'active': '进行中',
    'earned': '未完成任务',
    'dueSoon': '即将截止',
    'days': '剩余 {count} 天',
    'yourProjects': '我的项目',
    'viewAll': '查看全部',
    'tasks': '任务',
    'filesCount': '文件',
    'progress': '进度',
    'due': '截止日期',
    'client': '客户',
    'budget': '预算',
    'status': '状态',
    'addProject': '新建项目',
    'projectName': '项目名称',
    'clientName': '客户 / 公司',
    'budgetAmount': '约定预算',
    'currency': '货币',
    'deadline': '截止日期',
    'cancel': '取消',
    'create': '创建项目',
    'noProjects': '还没有项目',
    'startProject': '添加项目，开始整理你的自由职业工作。',
    'allProjects': '全部项目',
    'filterActive': '进行中',
    'filterCompleted': '已完成',
    'filterAll': '全部',
    'addTask': '添加任务',
    'taskName': '接下来要做什么？',
    'add': '添加',
    'markDone': '标记完成',
    'markOpen': '重新打开任务',
    'attachments': '项目附件',
    'addFiles': '添加文件',
    'noFiles': '还没有附件',
    'filesHint': '把需求文档、参考资料和交付文件放在对应项目里。',
    'remove': '移除',
    'removeFileTitle': '移除此附件？',
    'removeFileBody': '同时会删除设备上保存的副本。',
    'delete': '删除',
    'fileSaved': '文件已保存在本设备',
    'fileError': '无法添加该文件，请换一个文件重试。',
    'language': '语言',
    'english': 'English',
    'chinese': '简体中文',
    'settings': '偏好设置',
    'overdue': '已逾期',
    'completed': '已完成',
    'inProgress': '进行中',
    'upcoming': '待开始',
    'tasksDone': '已完成 {count} 项任务',
    'totalTasks': '共 {count} 项任务',
    'storageNote': '附件仅保存在本设备，不会上传到云端。',
    'emptyFiles': '还没有附件',
    'fileTypes': '可以选择需求文档、图片、PDF 或其他项目文件。',
    'projectCreated': '项目已创建',
    'taskAdded': '任务已添加',
    'confirm': '确定',
    'selectDeadline': '选择截止日期',
    'projectDetails': '项目详情',
    'noTasks': '还没有任务，添加一个下一步行动吧。',
    'more': '更多',
    'uploadLimit': '大文件会占用较多设备存储空间。',
    'addAttachment': '添加附件',
    'searchProjects': '搜索项目或客户',
    'emptySearch': '试试其他关键词，或创建第一个项目。',
    'allFiles': '全部文件',
    'preferences': '偏好设置',
    'languageHint': '选择工作台中使用的语言。',
    'privacyNote': '项目和附件保存在本设备。附件会复制到应用专属目录，不会上传到云服务。',
    'projectMissing': '该项目已不可用。',
    'deleteProject': '删除项目',
    'deleteProjectBody': '此项目及其保存的附件副本将从本设备移除。',
    'reopenProject': '重新打开项目',
    'completeProject': '标记为已完成',
    'filesAdded': '已添加 {count} 个文件',
    'demoGuide': '演示导览与技术亮点',
    'guideIntroTitle': '快速了解 Focusday',
    'guideIntroBody': '从项目建立、任务推进到交付资料，完整走一遍工作流程，再看看这个个人 Demo 体现的工程设计。',
    'walkthrough': '推荐演示顺序',
    'guideStep1Title': '从工作总览开始',
    'guideStep1Body': '快速查看进行中的项目、未完成任务和即将截止事项。',
    'guideStep2Title': '打开项目并更新进度',
    'guideStep2Body': '勾选项目清单，展示进度如何根据任务状态自动更新。',
    'guideStep3Title': '创建、搜索和筛选项目',
    'guideStep3Body': '创建含客户、预算和截止日期的项目，再按项目名或客户名查找。',
    'guideStep4Title': '为项目添加文件',
    'guideStep4Body': '导入需求文档或示例交付物，查看名称和大小，然后安全移除。',
    'guideStep5Title': '切换语言并重新打开应用',
    'guideStep5Body': '在简体中文和英文间切换，再重启应用展示语言偏好和项目数据已保存。',
    'technicalHighlights': '这个 Demo 展示的工程能力',
    'architectureTitle': '界面与工作区状态分离',
    'architectureBody': '页面通过独立的工作区控制器操作数据模型，项目、任务和附件结构清晰。',
    'persistenceTitle': '本地数据持久化',
    'persistenceBody': '项目记录和语言偏好经过序列化，可在应用重新启动后恢复。',
    'fileSafetyTitle': '有边界的文件生命周期',
    'fileSafetyBody': '导入文件复制到应用专属目录；移除操作只删除该专用目录内的文件。',
    'localizationTitle': '中英文国际化',
    'localizationBody': '应用文案和 Material 系统组件通过语言代理按地区设置显示。',
    'testingTitle': '组件级回归检查',
    'testingBody': '测试覆盖工作台总览、项目列表跳转和切换到英文。',
    'demoBoundary': '这是个人作品集概念 Demo：附件仅保存在本机，不代表具备云端上传、账号、同步能力，也不代表真实客户交付或成果。',
  };
}

class AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const AppStringsDelegate();
  @override
  bool isSupported(Locale locale) =>
      const ['en', 'zh'].contains(locale.languageCode);
  @override
  Future<AppStrings> load(Locale locale) async => AppStrings(locale);
  @override
  bool shouldReload(AppStringsDelegate old) => false;
}
