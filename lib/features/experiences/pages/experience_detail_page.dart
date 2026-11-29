import 'package:flutter/material.dart';
import 'package:portfolio_mobile/core/themes/base_colors.dart';
import 'package:portfolio_mobile/core/themes/font_theme.dart';
import 'package:portfolio_mobile/features/experiences/models/experience.dart';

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
    final isOngoing = experience.isCurrentlyOngoing;

    return Scaffold(
      backgroundColor: BaseColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: BaseColors.primary,
            foregroundColor: Colors.white,
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: hasThumbnail
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          experience.thumbnail,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const _ThumbnailPlaceholder(),
                        ),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black54],
                            ),
                          ),
                        ),
                      ],
                    )
                  : const _ThumbnailPlaceholder(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    experience.title,
                    style: FontTheme.headlineLarge.copyWith(
                      color: BaseColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(
                          Icons.sell_rounded,
                          size: 18,
                          color: BaseColors.primary700,
                        ),
                        label: Text('Category: ${experience.categoryLabel}'),
                        backgroundColor: BaseColors.primary50,
                        labelStyle: FontTheme.labelLarge.copyWith(
                          color: BaseColors.primary700,
                        ),
                        side: BorderSide.none,
                      ),
                      Chip(
                        avatar: Icon(
                          isOngoing
                              ? Icons.bolt_rounded
                              : Icons.check_circle_rounded,
                          size: 18,
                          color: isOngoing
                              ? BaseColors.secondary700
                              : BaseColors.textSecondary,
                        ),
                        label: Text(
                          isOngoing
                              ? 'Status: Ongoing'
                              : 'Status: Ended on ${_formatDate(experience.endedAt!)}',
                        ),
                        backgroundColor: isOngoing
                            ? BaseColors.secondary50
                            : BaseColors.border.withValues(alpha: 0.3),
                        labelStyle: FontTheme.labelLarge.copyWith(
                          color: isOngoing
                              ? BaseColors.secondary700
                              : BaseColors.textSecondary,
                        ),
                        side: BorderSide.none,
                      ),
                    ],
                  ),
                  if (experience.startedAt != null) ...[
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_rounded,
                          size: 16,
                          color: BaseColors.textSecondary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Started on: ${_formatDate(experience.startedAt!)}',
                          style: FontTheme.bodyMedium.copyWith(
                            color: BaseColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: BaseColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: BaseColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description',
                          style: FontTheme.titleMedium.copyWith(
                            color: BaseColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          experience.description,
                          style: FontTheme.bodyMedium.copyWith(
                            color: BaseColors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ThumbnailPlaceholder extends StatelessWidget {
  const _ThumbnailPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [BaseColors.primary500, BaseColors.primary800],
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.work_history_rounded,
          size: 64,
          color: Colors.white70,
        ),
      ),
    );
  }
}
