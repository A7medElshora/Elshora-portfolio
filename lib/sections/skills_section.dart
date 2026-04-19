import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../theme/app_theme.dart';
import '../widgets/animate_on_scroll.dart';
import '../widgets/section_title.dart';
import '../features/portfolio/presentation/cubit/portfolio_cubit.dart';
import '../features/portfolio/presentation/cubit/portfolio_state.dart';
import '../features/portfolio/data/models/portfolio_models.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 48,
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
                  title: isArabic ? 'المهارات' : 'Skills & Expertise',
                  subtitle: isArabic
                      ? 'التقنيات والأدوات التي أتقنها'
                      : 'Technologies and tools I work with',
                ),
              ),
              const SizedBox(height: 40),
              BlocBuilder<PortfolioCubit, PortfolioState>(
                builder: (context, state) {
                  if (state is PortfolioLoading) {
                    return Skeletonizer(
                      enabled: true,
                      child: _buildGrid(
                          List.generate(
                              6,
                              (index) => SkillModel(
                                  name: 'Loading Skill', proficiency: 80)),
                          isDark),
                    );
                  } else if (state is PortfolioLoaded) {
                    final skills = state.skills ?? [];
                    if (skills.isEmpty) {
                      return const Text('No skills found');
                    }
                    return _buildGrid(skills, isDark);
                  } else if (state is PortfolioError) {
                    return Text('Error: ${state.message}');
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

  Widget _buildGrid(List<SkillModel> skills, bool isDark) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 800 ? 2 : 1;

        // Group skills or just list them. The API has category but for now let's list them.
        // Or we can group by category later if needed.

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 20,
            crossAxisSpacing: 40,
            mainAxisExtent: 80, // Increased height slightly
          ),
          itemCount: skills.length,
          itemBuilder: (context, index) {
            return AnimateOnScroll(
              delay: Duration(milliseconds: index * 50),
              child: _SkillBar(skill: skills[index], isDark: isDark),
            );
          },
        );
      },
    );
  }
}

class _SkillBar extends StatelessWidget {
  final SkillModel skill;
  final bool isDark;

  const _SkillBar({required this.skill, required this.isDark});

  IconData _getIcon(String? iconName) {
    switch (iconName?.toLowerCase()) {
      case 'flutter':
        return Icons.phone_android;
      case 'dart':
        return Icons.code;
      case 'firebase':
        return Icons.cloud;
      case 'api':
        return Icons.api;
      case 'git':
        return FontAwesomeIcons.gitAlt;
      case 'github':
        return FontAwesomeIcons.github;
      case 'design':
        return Icons.brush;
      case 'web':
        return Icons.web;
      case 'database':
        return FontAwesomeIcons.database;
      case 'smartphone':
        return Icons.smartphone;
      case 'briefcase':
        return FontAwesomeIcons.briefcase;
      default:
        return Icons.code;
    }
  }

  Color _getColor(String? name) {
    final hash = name.hashCode;
    final colors = [
      const Color(0xFF02569B), // Flutter Blue
      const Color(0xFFFFCA28), // Amber
      const Color(0xFF4CAF50), // Green
      const Color(0xFF6C63FF), // Purple
      const Color(0xFFE91E63), // Pink
      const Color(0xFF00BCD4), // Cyan
      const Color(0xFF3DDC84), // Android Green
      const Color(0xFFF44336), // Red
    ];
    return colors[hash.abs() % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final level = (skill.proficiency ?? 0) / 100.0;
    final color = _getColor(skill.name);
    final icon = _getIcon(skill.icon);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(width: 12),
            Text(
              skill.name ?? '',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : const Color(0xFF1A1A2E),
              ),
            ),
            const Spacer(),
            Text(
              '${(level * 100).toInt()}%',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 8,
          decoration: BoxDecoration(
            color:
                isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(8),
          ),
          child: LayoutBuilder(builder: (context, constraints) {
            return Stack(
              children: [
                Container(
                  width: constraints.maxWidth * level,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        color,
                        color.withOpacity(0.6),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ),
      ],
    );
  }
}
