import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focusday_demo/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('shows the freelance workspace and navigates to projects',
      (tester) async {
    await tester.pumpWidget(const FocusDayApp());
    await tester.pumpAndSettle();

    expect(find.text('把好项目，一步步\n做成好成果。'), findsOneWidget);
    await tester.tap(find.text('演示导览与技术亮点'));
    await tester.pumpAndSettle();
    expect(find.text('推荐演示顺序'), findsOneWidget);
    await tester.drag(find.byType(ListView).first, const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('界面与工作区状态分离'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    await tester.tap(find.text('项目').last);
    await tester.pumpAndSettle();
    expect(find.text('Brand refresh website'), findsOneWidget);
    expect(find.text('Summer product campaign'), findsOneWidget);
  });

  testWidgets('switches workspace language to English', (tester) async {
    await tester.pumpWidget(const FocusDayApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('偏好设置').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Preferences'), findsAtLeastNWidgets(1));
  });
}
