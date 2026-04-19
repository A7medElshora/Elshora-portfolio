import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:visibility_detector/visibility_detector.dart'; // Added missing import
import '../theme/app_theme.dart';
import '../features/portfolio/presentation/cubit/portfolio_cubit.dart';
import '../features/portfolio/presentation/cubit/portfolio_state.dart';
import '../features/portfolio/data/models/portfolio_models.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0D0D1A) : const Color(0xFFF4F6FF),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 48,
              vertical: 60,
            ),
            child: BlocBuilder<PortfolioCubit, PortfolioState>(
              builder: (context, state) {
                if (state is PortfolioLoading) {
                  return Skeletonizer(
                    enabled: true,
                    child: _buildStatsGrid(
                        List.generate(
                            4,
                            (index) =>
                                StatModel(labelEn: 'Loading...', value: 100)),
                        isMobile,
                        isDark,
                        isArabic),
                  );
                } else if (state is PortfolioLoaded) {
                  final stats = state.stats ?? [];
                  if (stats.isEmpty) return const SizedBox.shrink();
                  return _buildStatsGrid(stats, isMobile, isDark, isArabic);
                } else if (state is PortfolioError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsGrid(
      List<StatModel> stats, bool isMobile, bool isDark, bool isArabic) {
    if (isMobile) {
      return GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
        children: stats
            .map((s) => _StatCard(stat: s, isDark: isDark, isArabic: isArabic))
            .toList(),
      );
    } else {
      return Row(
        children: stats
            .map((s) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child:
                        _StatCard(stat: s, isDark: isDark, isArabic: isArabic),
                  ),
                ))
            .toList(),
      );
    }
  }
}

class _StatCard extends StatefulWidget {
  final StatModel stat;
  final bool isDark;
  final bool isArabic;

  const _StatCard(
      {required this.stat, required this.isDark, required this.isArabic});

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _countAnim;
  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );

    // Parse value, handle if it's string or int
    double endValue = 0.0;
    if (widget.stat.value is int) {
      endValue = (widget.stat.value as int).toDouble();
    } else if (widget.stat.value is double) {
      endValue = widget.stat.value as double;
    } else if (widget.stat.value is String) {
      endValue = double.tryParse(widget.stat.value) ?? 0.0;
    }

    _countAnim = Tween<double>(
      begin: 0.0,
      end: endValue,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  IconData _getIcon(String? iconName) {
    switch (iconName?.toLowerCase()) {
      case 'briefcase':
        return FontAwesomeIcons.briefcase;
      case 'star':
        return Icons.star_rounded;
      case 'download':
        return Icons.download_rounded;
      case 'groups':
        return Icons.groups_rounded;
      case 'project':
        return Icons.apps_rounded;
      case 'experience':
        return Icons.timeline_rounded;
      case 'clients':
        return Icons.people_rounded;
      default:
        return Icons.star_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final icon = _getIcon(widget.stat.icon);
    final label = widget.isArabic
        ? (widget.stat.labelAr ?? '')
        : (widget.stat.labelEn ?? '');

    return VisibilityDetector(
      key: Key('stat_${widget.stat.id ?? label}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.3 && !_hasStarted) {
          if (mounted) {
            setState(() {
              _hasStarted = true;
              _controller.forward();
            });
          }
        }
      },
      child: Container(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        decoration: BoxDecoration(
          color: widget.isDark ? Colors.white.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: widget.isDark
                ? Colors.white.withOpacity(0.08)
                : Colors.grey.shade100,
          ),
          boxShadow: [
            if (!widget.isDark)
              BoxShadow(
                color: Colors.grey.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 14),
            AnimatedBuilder(
              animation: _countAnim,
              builder: (context, _) {
                return Text(
                  '${_countAnim.value.toInt()}${widget.stat.suffix ?? ''}',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color:
                        widget.isDark ? Colors.white : const Color(0xFF1A1A2E),
                  ),
                );
              },
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: widget.isDark ? Colors.white54 : Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
