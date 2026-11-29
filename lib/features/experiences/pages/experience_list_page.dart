import 'package:flutter/material.dart';
import 'package:portfolio_mobile/core/services/api_client.dart';
import 'package:portfolio_mobile/core/themes/base_colors.dart';
import 'package:portfolio_mobile/core/themes/font_theme.dart';
import 'package:portfolio_mobile/core/widgets/left_drawer.dart';
import 'package:portfolio_mobile/features/experiences/models/experience.dart';
import 'package:portfolio_mobile/features/experiences/pages/experience_detail_page.dart';
import 'package:provider/provider.dart';

class ExperienceListPage extends StatefulWidget {
  const ExperienceListPage({super.key});

  @override
  State<ExperienceListPage> createState() => _ExperienceListPageState();
}

class _ExperienceListPageState extends State<ExperienceListPage> {
  late Future<List<Experience>> _experiencesFuture;

  @override
  void initState() {
    super.initState();
    _experiencesFuture = context.read<ApiClient>().getExperiences();
  }

  Future<void> _reload() async {
    final future = context.read<ApiClient>().getExperiences();
    setState(() {
      _experiencesFuture = future;
    });
    await future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BaseColors.background,
      appBar: AppBar(
        title: const Text('Experiences', style: TextStyle(color: Colors.white)),
        backgroundColor: BaseColors.primary,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: FutureBuilder<List<Experience>>(
        future: _experiencesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: BaseColors.primary),
            );
          }

          if (snapshot.hasError) {
            return _ErrorState(
              message: 'Failed to load experiences: ${snapshot.error}',
              onRetry: _reload,
            );
          }

          final experiences = snapshot.data ?? const <Experience>[];

          if (experiences.isEmpty) {
            return RefreshIndicator(
              onRefresh: _reload,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.7,
                  child: const _EmptyState(
                    icon: Icons.work_history_outlined,
                    message: 'No experiences found.',
                  ),
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _reload,
            color: BaseColors.primary,
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
              itemCount: experiences.length,
              itemBuilder: (context, index) {
                final experience = experiences[index];
                return _ExperienceCard(
                  experience: experience,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ExperienceDetailPage(experience: experience),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  const _ExperienceCard({required this.experience, required this.onTap});

  final Experience experience;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isOngoing = experience.isCurrentlyOngoing;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      color: BaseColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: BaseColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Thumbnail(url: experience.thumbnail),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      experience.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FontTheme.titleMedium.copyWith(
                        color: BaseColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        _Pill(
                          label: experience.categoryLabel,
                          color: BaseColors.primary700,
                          background: BaseColors.primary50,
                        ),
                        _Pill(
                          label: isOngoing ? 'Ongoing' : 'Ended',
                          color: isOngoing
                              ? BaseColors.secondary700
                              : BaseColors.textSecondary,
                          background: isOngoing
                              ? BaseColors.secondary50
                              : BaseColors.border.withValues(alpha: 0.3),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      experience.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FontTheme.bodySmall.copyWith(
                        color: BaseColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.chevron_right_rounded,
                color: BaseColors.textDisabled,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final hasUrl = url.trim().isNotEmpty;

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 56,
        height: 56,
        color: BaseColors.primary50,
        child: hasUrl
            ? Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const _ThumbnailIcon(),
              )
            : const _ThumbnailIcon(),
      ),
    );
  }
}

class _ThumbnailIcon extends StatelessWidget {
  const _ThumbnailIcon();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Icon(
        Icons.work_history_rounded,
        color: BaseColors.primary400,
        size: 26,
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.color,
    required this.background,
  });

  final String label;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: FontTheme.labelSmall.copyWith(color: color)),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 56, color: BaseColors.textDisabled),
          const SizedBox(height: 12),
          Text(
            message,
            style: FontTheme.bodyMedium.copyWith(
              color: BaseColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: BaseColors.error,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: FontTheme.bodyMedium.copyWith(
                color: BaseColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: BaseColors.primary,
                foregroundColor: Colors.white,
              ),
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
