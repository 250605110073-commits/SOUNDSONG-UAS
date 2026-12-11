
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sound_song_uas/theme/app_theme.dart';

void main() {
  testWidgets(
    'SOUNDSONG theme builds successfully',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: const Scaffold(
            body: Center(
              child: Text('SOUNDSONG'),
            ),
          ),
        ),
      );

      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.text('SOUNDSONG'), findsOneWidget);
    },
  );
}
