import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio_mobile/core/themes/base_colors.dart';
import 'package:portfolio_mobile/core/themes/font_theme.dart';
import 'package:portfolio_mobile/features/projects/models/project.dart';

class ProjectDetailPage extends StatelessWidget {
  const ProjectDetailPage({required this.project, super.key});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final hasImage = project.projectImageUrl.trim().isNotEmpty;
    final hasUrl = project.projectUrl.trim().isNotEmpty;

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
              background: hasImage
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          project.projectImageUrl,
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
                    project.title,
                    style: FontTheme.headlineLarge.copyWith(
                      color: BaseColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Chip(
                    avatar: const Icon(
                      Icons.memory_rounded,
                      size: 18,
                      color: BaseColors.primary700,
                    ),
                    label: Text('Tech Stack: ${project.techStack}'),
                    backgroundColor: BaseColors.primary50,
                    labelStyle: FontTheme.labelLarge.copyWith(
                      color: BaseColors.primary700,
                    ),
                    side: BorderSide.none,
                  ),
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
                          project.description,
                          style: FontTheme.bodyMedium.copyWith(
                            color: BaseColors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (hasUrl) ...[
                    const SizedBox(height: 16),
                    Material(
                      color: BaseColors.primary50,
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () async {
                          await Clipboard.setData(
                            ClipboardData(text: project.projectUrl),
                          );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Project URL copied to clipboard',
                                ),
                              ),
                            );
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.link_rounded,
                                color: BaseColors.primary700,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Project URL: ${project.projectUrl}',
                                  style: FontTheme.bodyMedium.copyWith(
                                    color: BaseColors.primary700,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const Icon(
                                Icons.copy_rounded,
                                size: 18,
                                color: BaseColors.primary700,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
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
        child: Icon(Icons.folder_rounded, size: 64, color: Colors.white70),
      ),
    );
  }
}
