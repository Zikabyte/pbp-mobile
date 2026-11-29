// Widget tests for ExperienceDetailPage: rendering of an ongoing experience
// without a thumbnail, and an ended experience with one.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_mobile/features/experiences/models/experience.dart';
import 'package:portfolio_mobile/features/experiences/pages/experience_detail_page.dart';

void main() {
  group('ExperienceDetailPage', () {
    testWidgets('shows all fields for an ongoing experience', (
      WidgetTester tester,
    ) async {
      const experience = Experience(
        title: 'Software Engineer Intern',
        description: 'Worked on the mobile app.',
        category: 'internship',
      );

      await tester.pumpWidget(
        const MaterialApp(home: ExperienceDetailPage(experience: experience)),
      );

      expect(find.text('Software Engineer Intern'), findsWidgets);
      expect(find.text('Category: Internship'), findsOneWidget);
      expect(find.text('Status: Ongoing'), findsOneWidget);
      expect(find.text('Worked on the mobile app.'), findsOneWidget);
    });

    testWidgets('shows the end date and thumbnail for an ended experience', (
      WidgetTester tester,
    ) async {
      final experience = Experience(
        title: 'Research Assistant',
        description: 'Helped with data analysis.',
        category: 'research',
        thumbnail: 'https://example.com/thumbnail.png',
        endedAt: DateTime(2024, 3, 15),
      );

      await tester.pumpWidget(
        MaterialApp(home: ExperienceDetailPage(experience: experience)),
      );

      expect(find.text('Category: Research'), findsOneWidget);
      expect(find.text('Status: Ended on 15/03/2024'), findsOneWidget);
    });
  });
}
