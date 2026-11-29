import 'package:flutter/material.dart';
import 'package:portfolio_mobile/core/themes/base_colors.dart';
import 'package:portfolio_mobile/features/experiences/models/experience.dart';

const Map<String, String> _categoryLabels = {
  'internship': 'Internship',
  'research': 'Research',
  'volunteer': 'Volunteer',
  'part-time': 'Part-Time',
  'full-time': 'Full-Time',
  'freelance': 'Freelance',
};

String _formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
}

class ExperienceDetailPage extends StatelessWidget {
  const ExperienceDetailPage({required this.experience, super.key});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final hasThumbnail = experience.thumbnail.trim().isNotEmpty;
    final isOngoing = experience.isOngoing ?? experience.endedAt == null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          experience.title,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: BaseColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasThumbnail) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  experience.thumbnail,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              experience.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Category: ${_categoryLabels[experience.category] ?? experience.category}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              isOngoing
                  ? 'Status: Ongoing'
                  : 'Status: Ended on ${_formatDate(experience.endedAt!)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (experience.startedAt != null) ...[
              const SizedBox(height: 8),
              Text('Started on: ${_formatDate(experience.startedAt!)}'),
            ],
            const SizedBox(height: 16),
            Text(experience.description),
          ],
        ),
      ),
    );
  }
}
