import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_strings.dart';
import 'models/workspace_controller.dart';
import 'screens/workspace_screen.dart';

void main() => runApp(const FocusDayApp());

class FocusDayApp extends StatefulWidget {
  const FocusDayApp({super.key});

  @override
  State<FocusDayApp> createState() => _FocusDayAppState();
}

class _FocusDayAppState extends State<FocusDayApp> {
  final WorkspaceController _workspace = WorkspaceController();

  @override
  void initState() {
    super.initState();
    _workspace.load();
  }

  @override
  void dispose() {
    _workspace.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _workspace,
        builder: (context, _) => MaterialApp(
          title: 'Focusday',
          debugShowCheckedModeBanner: false,
          locale: _workspace.locale,
          supportedLocales: const [Locale('zh', 'CN'), Locale('en')],
          localizationsDelegates: const [
            AppStringsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(0xFFF6F7FB),
            colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF6558D3),
                brightness: Brightness.light,
                surface: Colors.white),
          ),
          home: _workspace.isReady
              ? WorkspaceScreen(workspace: _workspace)
              : const _LoadingScreen(),
        ),
      );
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: CircularProgressIndicator()));
}
