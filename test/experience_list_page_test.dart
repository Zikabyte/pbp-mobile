// Widget tests for ExperienceListPage: loading, populated list with
// navigation to the detail page, empty state, and the error/retry path.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:portfolio_mobile/features/experiences/pages/experience_detail_page.dart';
import 'package:portfolio_mobile/features/experiences/pages/experience_list_page.dart';

import 'test_helpers.dart';

void main() {
  group('ExperienceListPage', () {
    testWidgets('shows experiences and navigates to the detail page on tap', (
      WidgetTester tester,
    ) async {
      final client = MockClient((request) async {
        return http.Response(
          '[{"id": "uuid-1", "title": "Software Engineer Intern", '
          '"description": "Worked on the mobile app.", '
          '"category": "internship", "thumbnail": "", '
          '"started_at": "2024-01-01", "ended_at": null, '
          '"is_ongoing": true}]',
          200,
        );
      });

      await tester.pumpWidget(
        wrapWithProviders(const ExperienceListPage(), client: client),
      );
      await tester.pumpAndSettle();

      expect(find.text('Software Engineer Intern'), findsOneWidget);

      await tester.tap(find.text('Software Engineer Intern'));
      await tester.pumpAndSettle();

      expect(find.byType(ExperienceDetailPage), findsOneWidget);
    });

    testWidgets('shows an empty state message when there are no experiences', (
      WidgetTester tester,
    ) async {
      final client = MockClient((request) async {
        return http.Response('[]', 200);
      });

      await tester.pumpWidget(
        wrapWithProviders(const ExperienceListPage(), client: client),
      );
      await tester.pumpAndSettle();

      expect(find.text('No experiences found.'), findsOneWidget);
    });

    testWidgets('shows an error with a retry button on failure', (
      WidgetTester tester,
    ) async {
      final client = MockClient((request) async {
        return http.Response('Internal Server Error', 500);
      });

      await tester.pumpWidget(
        wrapWithProviders(const ExperienceListPage(), client: client),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('Failed to load experiences'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'Retry'), findsOneWidget);
    });
  });
}
