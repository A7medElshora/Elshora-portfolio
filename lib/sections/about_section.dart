import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../theme/app_theme.dart';
import '../widgets/animate_on_scroll.dart';
import '../widgets/section_title.dart';
import '../l10n/app_localizations.dart';
import '../features/portfolio/presentation/cubit/portfolio_cubit.dart';
import '../features/portfolio/presentation/cubit/portfolio_state.dart';
import '../features/portfolio/data/models/portfolio_models.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 48,
        vertical: 80,
      ),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F0F1E) : Colors.white,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              AnimateOnScroll(
                child: SectionTitle(
                  title: l10n.aboutMeTitle,
                  subtitle:
                      isArabic ? 'تعرف عليّ أكثر' : 'Get to know me better',
                ),
              ),
              AnimateOnScroll(
                delay: const Duration(milliseconds: 200),
                child: BlocBuilder<PortfolioCubit, PortfolioState>(
                  builder: (context, state) {
                    List<_InfoItem> infoItems = [];
                    List<ExperienceModel> experiences = [];
                    String bio = l10n.aboutMeContent;
                    bool isLoading = true;

                    if (state is PortfolioLoaded) {
                      final info = state.personalInfo;
                      if (info != null) {
                        bio = isArabic
                            ? (info.bioAr ?? bio)
                            : (info.bioEn ?? bio);
                        infoItems = [
                          if (info.location != null)
                            _InfoItem(
                                FontAwesomeIcons.locationDot, info.location!),
                          if (info.email != null)
                            _InfoItem(FontAwesomeIcons.envelope, info.email!),
                          if (info.phone != null)
                            _InfoItem(FontAwesomeIcons.phone, info.phone!),
                          if (info.education != null)
                            _InfoItem(FontAwesomeIcons.graduationCap,
                                info.education!),
                        ];
                      } else {
                        // Fallback defaults if null
                        infoItems = [
                          _InfoItem(FontAwesomeIcons.locationDot,
                              isArabic ? 'القاهرة، مصر' : 'Cairo, Egypt'),
                          const _InfoItem(FontAwesomeIcons.envelope,
                              'elshoraa14@gmail.com'),
                          const _InfoItem(
                              FontAwesomeIcons.phone, '+201050815073'),
                          _InfoItem(
                              FontAwesomeIcons.graduationCap,
                              isArabic
                                  ? 'بكالوريوس تكنولوجيا المعلومات'
                                  : 'B.S. Information Technology'),
                        ];
                      }

                      experiences = state.experience ?? [];
                      // Sort by start date descending if needed, but API usually returns specific order.
                      // Let's assume API order or sort locally if we had dates.
                      // ExperienceModel has duration, company, position.

                      isLoading = false;
                    } else if (state is PortfolioError) {
                      isLoading = false;
                      // use defaults
                      infoItems = [
                        _InfoItem(FontAwesomeIcons.locationDot,
                            isArabic ? 'القاهرة، مصر' : 'Cairo, Egypt'),
                        const _InfoItem(
                            FontAwesomeIcons.envelope, 'elshoraa14@gmail.com'),
                        const _InfoItem(
                            FontAwesomeIcons.phone, '+201050815073'),
                        _InfoItem(
                            FontAwesomeIcons.graduationCap,
                            isArabic
                                ? 'بكالوريوس تكنولوجيا المعلومات'
                                : 'B.S. Information Technology'),
                      ];
                    } else {
                      // Loading defaults
                      infoItems = [
                        _InfoItem(FontAwesomeIcons.locationDot, 'Loading...'),
                        const _InfoItem(
                            FontAwesomeIcons.envelope, 'Loading...'),
                        const _InfoItem(FontAwesomeIcons.phone, 'Loading...'),
                      ];
                    }

                    return Skeletonizer(
                      enabled: isLoading && state is PortfolioLoading,
                      child: isMobile
                          ? _buildMobileLayout(context, isDark, l10n, infoItems,
                              isArabic, bio, experiences)
                          : _buildDesktopLayout(context, isDark, l10n,
                              infoItems, isArabic, bio, experiences),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(
      BuildContext context,
      bool isDark,
      AppLocalizations l10n,
      List<_InfoItem> infoItems,
      bool isArabic,
      String bio,
      List<ExperienceModel> experiences) {
    return Row(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left side - info cards
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment:
                isArabic ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Text(
                bio,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      height: 1.8,
                      fontSize: 16,
                    ),
                textAlign: isArabic ? TextAlign.right : TextAlign.left,
              ),
              const SizedBox(height: 32),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: infoItems
                    .map((item) => _InfoChip(item: item, isDark: isDark))
                    .toList(),
              ),
            ],
          ),
        ),
        const SizedBox(width: 60),
        // Right side - experience highlights
        Expanded(
          flex: 4,
          child: _buildExperienceCards(context, isDark, isArabic, experiences),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(
      BuildContext context,
      bool isDark,
      AppLocalizations l10n,
      List<_InfoItem> infoItems,
      bool isArabic,
      String bio,
      List<ExperienceModel> experiences) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          bio,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                height: 1.8,
                fontSize: 15,
              ),
          textAlign: isArabic ? TextAlign.right : TextAlign.left,
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: infoItems
              .map((item) => _InfoChip(item: item, isDark: isDark))
              .toList(),
        ),
        const SizedBox(height: 32),
        _buildExperienceCards(context, isDark, isArabic, experiences),
      ],
    );
  }

  Widget _buildExperienceCards(BuildContext context, bool isDark, bool isArabic,
      List<ExperienceModel> experiences) {
    if (experiences.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: experiences.asMap().entries.map((entry) {
        final exp = entry.value;
        // The API model for Experience does not strictly show localized fields in the example, 
        // unlike Projects/Stats/BIO. We will use the available fields.
        // If the API supports localization for these, the model needs to be updated.
        // For now, we use what we have in the model.
        final title = exp.jobTitle ?? ''; 
        final company = exp.company ?? '';
        final start = exp.periodStart ?? '';
        final end = exp.periodEnd ?? 'Present';
        final period = '$start - $end';
        
        return AnimateOnScroll(
          delay: Duration(milliseconds: entry.key * 150),
          slideOffset: const Offset(40, 0),
          child: _ExperienceCard(
            item: _ExpItem(
                title: title,
                company: company,
                period: period,
                icon: FontAwesomeIcons.briefcase, // Default icon
            ),
            isDark: isDark,
            isLast: entry.key == experiences.length - 1,
          ),
        );
      }).toList(),
    );
  }
}

class _InfoItem {
  final IconData icon;
  final String text;
  const _InfoItem(this.icon, this.text);
}

class _InfoChip extends StatelessWidget {
  final _InfoItem item;
  final bool isDark;

  const _InfoChip({required this.item, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color:
            isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFF5F7FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.08) : Colors.grey.shade200,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FaIcon(item.icon, size: 14, color: AppColors.primaryLight),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              item.text,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white70 : const Color(0xFF4A4A6A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpItem {
  final String title;
  final String company;
  final String period;
  final IconData icon;
  const _ExpItem({
    required this.title,
    required this.company,
    required this.period,
    required this.icon,
  });
}

class _ExperienceCard extends StatelessWidget {
  final _ExpItem item;
  final bool isDark;
  final bool isLast;

  const _ExperienceCard({
    required this.item,
    required this.isDark,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline indicator
          SizedBox(
            width: 40,
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryLight.withOpacity(0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(item.icon, color: Colors.white, size: 18),
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height:
                        80, // Approximate height, better than IntrinsicHeight for mobile
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: isDark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.grey.shade200,
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.03)
                    : const Color(0xFFF8F9FF),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.06)
                      : Colors.grey.shade100,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.company,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryLight,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.period,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.white38 : Colors.grey.shade500,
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
