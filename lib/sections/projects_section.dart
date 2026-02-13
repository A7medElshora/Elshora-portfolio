import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../theme/app_theme.dart';
import '../widgets/animate_on_scroll.dart';
import '../widgets/section_title.dart';
import '../widgets/gradient_button.dart';
import '../l10n/app_localizations.dart';
import '../features/portfolio/presentation/cubit/portfolio_cubit.dart';
import '../features/portfolio/presentation/cubit/portfolio_state.dart';
import '../features/portfolio/data/models/portfolio_models.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  String _activeFilter = 'All';

  List<ProjectModel> _getFilteredProjects(List<ProjectModel> projects) {
    if (_activeFilter == 'Published') {
      return projects.where((p) => p.published == true).toList();
    }
    if (_activeFilter == 'Development') {
      return projects.where((p) => p.published == false).toList();
    }
    return projects;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final l10n = AppLocalizations.of(context);

    final crossAxisCount = screenWidth >= 1100
        ? 3
        : screenWidth >= 700
            ? 2
            : 1;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 48,
        vertical: 80,
      ),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0D0D1A) : AppColors.surfaceLight,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              AnimateOnScroll(
                child: SectionTitle(
                  title: l10n?.myProjectsTitle ?? 'Projects',
                  subtitle: isArabic
                      ? 'مشاريع حقيقية قمت بتطويرها'
                      : 'Real-world projects I have developed',
                ),
              ),
              // Filter chips
              AnimateOnScroll(
                delay: const Duration(milliseconds: 100),
                child: _buildFilterChips(isDark, isArabic),
              ),
              const SizedBox(height: 32),
              // Project grid with BlocBuilder
              BlocBuilder<PortfolioCubit, PortfolioState>(
                builder: (context, state) {
                  if (state is PortfolioLoading) {
                    return Skeletonizer(
                      enabled: true,
                      child: _buildGrid(
                        List.generate(6, (index) => ProjectModel(name: 'Loading Project...')),
                        crossAxisCount, 
                        isMobile, 
                        isDark, 
                        isArabic
                      ),
                    );
                  } else if (state is PortfolioError) {
                     return Center(child: Text('Error: ${state.message}'));
                  } else if (state is PortfolioLoaded) {
                    final projects = state.projects ?? [];
                    final filtered = _getFilteredProjects(projects);
                    
                    if (filtered.isEmpty) {
                         return Center(
                             child: Text(
                                 isArabic ? 'لا توجد مشاريع' : 'No projects found',
                                 style: TextStyle(color: isDark ? Colors.white : Colors.black),
                             ),
                         );
                    }

                    return Column(
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          child: _buildGrid(filtered, crossAxisCount, isMobile, isDark, isArabic),
                        ),
                         if (filtered.length > 6) ...[
                            const SizedBox(height: 40),
                            GradientButton(
                              text: isArabic ? 'عرض كل المشاريع' : 'View All Projects',
                              icon: Icons.grid_view_rounded,
                              onPressed: () => _showAllProjects(context, filtered),
                            ),
                          ],
                      ],
                    );
                  }
                  return const SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGrid(List<ProjectModel> projects, int crossAxisCount, bool isMobile, bool isDark, bool isArabic) {
      final displayProjects = projects.length > 6 ? projects.sublist(0, 6) : projects;
      return GridView.builder(
        key: ValueKey(_activeFilter),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: isMobile ? 0.78 : 0.9,
        ),
        itemCount: displayProjects.length,
        itemBuilder: (context, index) {
          return AnimateOnScroll(
            delay: Duration(milliseconds: index * 80),
            child: _ProjectCard(
              project: displayProjects[index],
              isDark: isDark,
              isArabic: isArabic,
            ),
          );
        },
      );
  }

  Widget _buildFilterChips(bool isDark, bool isArabic) {
    final filters = [
      _FilterItem('All', isArabic ? 'الكل' : 'All'),
      _FilterItem('Published', isArabic ? 'منشور' : 'Published'),
      _FilterItem('Development', isArabic ? 'تطوير' : 'In Development'),
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: filters.map((f) {
        final isActive = _activeFilter == f.id;
        return GestureDetector(
          onTap: () => setState(() => _activeFilter = f.id),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            decoration: BoxDecoration(
              gradient: isActive ? AppColors.primaryGradient : null,
              color: isActive
                  ? null
                  : (isDark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.grey.shade100),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: isActive
                    ? Colors.transparent
                    : (isDark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.grey.shade200),
              ),
            ),
            child: Text(
              f.label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isActive
                    ? Colors.white
                    : (isDark ? Colors.white60 : Colors.grey.shade600),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  void _showAllProjects(BuildContext context, List<ProjectModel> projects) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth > 900) {
      showDialog(
        context: context,
        builder: (context) => Dialog(
          insetPadding: const EdgeInsets.all(40),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 1200,
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            child: _AllProjectsContent(projects: projects),
          ),
        ),
      );
    } else {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.9,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return _AllProjectsContent(
              projects: projects,
              scrollController: scrollController,
            );
          },
        ),
      );
    }
  }
}

class _FilterItem {
  final String id;
  final String label;
  const _FilterItem(this.id, this.label);
}

class _ProjectCard extends StatefulWidget {
  final ProjectModel project;
  final bool isDark;
  final bool isArabic;

  const _ProjectCard({required this.project, required this.isDark, required this.isArabic});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shortDesc = widget.isArabic 
        ? (widget.project.shortDescriptionAr ?? '') 
        : (widget.project.shortDescriptionEn ?? '');

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => _showDetails(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          transform: Matrix4.identity()..scale(_isHovered ? 1.03 : 1.0),
          decoration: BoxDecoration(
            color: widget.isDark ? const Color(0xFF1A1A2E) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _isHovered
                  ? AppColors.primaryLight.withOpacity(0.4)
                  : (widget.isDark
                      ? Colors.white.withOpacity(0.06)
                      : Colors.grey.shade100),
              width: _isHovered ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? AppColors.primaryLight.withOpacity(0.1)
                    : Colors.black.withOpacity(widget.isDark ? 0.2 : 0.05),
                blurRadius: _isHovered ? 30 : 15,
                offset: Offset(0, _isHovered ? 10 : 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    children: [
                      if ((widget.project.images ?? []).isNotEmpty)
                        Image.network(
                          widget.project.images!.first,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _imagePlaceholder(),
                        )
                      else
                        _imagePlaceholder(),
                      // Overlay on hover
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: _isHovered ? 1.0 : 0.0,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primaryLight.withOpacity(0.8),
                                AppColors.accent.withOpacity(0.6),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.visibility_rounded,
                              color: Colors.white,
                              size: 36,
                            ),
                          ),
                        ),
                      ),
                      // Published badge
                      if (widget.project.published == true)
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.check_circle,
                                    color: Colors.white, size: 14),
                                SizedBox(width: 4),
                                Text(
                                  'Published',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.project.name ?? '',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: widget.isDark
                              ? Colors.white
                              : const Color(0xFF1A1A2E),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Expanded(
                        child: Text(
                          shortDesc,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.5,
                            color: widget.isDark
                                ? Colors.white54
                                : Colors.grey.shade600,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.arrow_forward_rounded,
                            size: 16,
                            color: AppColors.primaryLight,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            l10n?.viewProject ?? 'View Details',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryLight,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: widget.isDark ? const Color(0xFF2D2D44) : Colors.grey.shade100,
      child: Center(
        child: Icon(
          Icons.image_not_supported_rounded,
          size: 40,
          color: widget.isDark ? Colors.white24 : Colors.grey.shade300,
        ),
      ),
    );
  }

  void _showDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _ProjectDetailsSheet(
        project: widget.project,
        isArabic: widget.isArabic,
      ),
    );
  }
}

class _ProjectDetailsSheet extends StatelessWidget {
  final ProjectModel project;
  final bool isArabic;

  const _ProjectDetailsSheet({required this.project, required this.isArabic});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final l10n = AppLocalizations.of(context);
    final longDesc = isArabic 
        ? (project.longDescriptionAr ?? '') 
        : (project.longDescriptionEn ?? '');

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              children: [
                // Handle bar
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white24 : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                // Header
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              project.name ?? '',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF1A1A2E),
                              ),
                            ),
                            if (project.published == true) ...[
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color:
                                      const Color(0xFF10B981).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  '✅ Published on Play Store',
                                  style: TextStyle(
                                    color: Color(0xFF10B981),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.1)
                                : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.close,
                              size: 20,
                              color: isDark ? Colors.white70 : Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ),
                // Carousel
                if ((project.images ?? []).isNotEmpty)
                  CarouselSlider(
                    options: CarouselOptions(
                      height: screenHeight * 0.45,
                      autoPlay: true,
                      autoPlayInterval: const Duration(seconds: 3),
                      enlargeCenterPage: true,
                      viewportFraction: screenWidth > 800 ? 0.45 : 0.75,
                    ),
                    items: project.images!.map((asset) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.network(
                            asset,
                            fit: BoxFit.contain,
                            width: double.infinity,
                            errorBuilder: (_, __, ___) => Container(
                              color: isDark
                                  ? const Color(0xFF2D2D44)
                                  : Colors.grey.shade100,
                              child: const Center(
                                child: Icon(Icons.broken_image,
                                    size: 40, color: Colors.grey),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  )
                else
                  Container(
                    height: 200,
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF2D2D44)
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: Icon(Icons.image_not_supported_rounded,
                          size: 48, color: Colors.grey),
                    ),
                  ),
                const SizedBox(height: 24),
                // Details
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    longDesc,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.7,
                      color: isDark ? Colors.white70 : Colors.grey.shade700,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                // Link button
                if ((project.appStoreLink ?? '').isNotEmpty || (project.playStoreLink ?? '').isNotEmpty)
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                            children: [
                                if ((project.playStoreLink ?? '').isNotEmpty)
                                    GradientButton(
                                        text: l10n?.viewProject ?? 'View on Play Store',
                                        icon: Icons.android,
                                        onPressed: () async {
                                            final uri = Uri.parse(project.playStoreLink!);
                                            if (await canLaunchUrl(uri)) {
                                                await launchUrl(uri, mode: LaunchMode.externalApplication);
                                            }
                                        },
                                    ),
                                if ((project.appStoreLink ?? '').isNotEmpty)
                                    ...[
                                        const SizedBox(height: 10),
                                        GradientButton(
                                            text: 'View on App Store',
                                            icon: Icons.apple,
                                            onPressed: () async {
                                                final uri = Uri.parse(project.appStoreLink!);
                                                if (await canLaunchUrl(uri)) {
                                                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                                                }
                                            },
                                        ),
                                    ]
                            ],
                        ),
                    ),
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AllProjectsContent extends StatelessWidget {
  final List<ProjectModel> projects;
  final ScrollController? scrollController;

  const _AllProjectsContent({
    required this.projects,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final crossCount = screenWidth >= 1000
        ? 3
        : screenWidth >= 600
            ? 2
            : 1;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: isDark ? Colors.white24 : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          // Header
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Text(
                  isArabic ? 'كل المشاريع' : 'All Projects',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white.withOpacity(0.1)
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.close,
                        size: 20, color: isDark ? Colors.white70 : Colors.grey),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              controller: scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              itemCount: projects.length,
              itemBuilder: (context, index) {
                return _ProjectCard(
                  project: projects[index],
                  isDark: isDark,
                  isArabic: isArabic,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
