import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../theme/app_theme.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final stats = [
      _StatItem(
        icon: Icons.apps_rounded,
        value: 13,
        suffix: '+',
        label: isArabic ? 'مشروع مكتمل' : 'Projects Completed',
      ),
      _StatItem(
        icon: Icons.star_rounded,
        value: 3,
        suffix: '+',
        label: isArabic ? 'سنوات خبرة' : 'Years Experience',
      ),
      _StatItem(
        icon: Icons.download_rounded,
        value: 500,
        suffix: '+',
        label: isArabic ? 'تحميل من المتجر' : 'Play Store Downloads',
      ),
      _StatItem(
        icon: Icons.groups_rounded,
        value: 10,
        suffix: '+',
        label: isArabic ? 'عملاء سعداء' : 'Happy Clients',
      ),
    ];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: isDark
            ? const LinearGradient(
                colors: [Color(0xFF1A1A3E), Color(0xFF0D0D1A)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )
            : const LinearGradient(
                colors: [Color(0xFFE8EAFF), Color(0xFFF0F2FF)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 48,
              vertical: 60,
            ),
            child: isMobile
                ? GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                    children: stats
                        .map((s) => _StatCard(stat: s, isDark: isDark))
                        .toList(),
                  )
                : Row(
                    children: stats
                        .map((s) => Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: _StatCard(stat: s, isDark: isDark),
                              ),
                            ))
                        .toList(),
                  ),
          ),
        ),
      ),
    );
  }
}

class _StatItem {
  final IconData icon;
  final int value;
  final String suffix;
  final String label;
  const _StatItem({
    required this.icon,
    required this.value,
    required this.suffix,
    required this.label,
  });
}

class _StatCard extends StatefulWidget {
  final _StatItem stat;
  final bool isDark;

  const _StatCard({required this.stat, required this.isDark});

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
    _countAnim = Tween<double>(
      begin: 0.0,
      end: widget.stat.value.toDouble(),
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return VisibilityDetector(
      key: Key('stat_${widget.stat.label}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.3 && !_hasStarted) {
          _hasStarted = true;
          _controller.forward();
        }
      },
      child: Container(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        decoration: BoxDecoration(
          gradient: widget.isDark
              ? LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.04),
                    Colors.white.withOpacity(0.02),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : const LinearGradient(
                  colors: [Colors.white, Color(0xFFF8F9FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: widget.isDark
                ? Colors.white.withOpacity(0.08)
                : Colors.grey.shade100,
          ),
          boxShadow: [
            if (!widget.isDark)
              BoxShadow(
                color: Colors.grey.withOpacity(0.08),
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
              child: Icon(widget.stat.icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 14),
            AnimatedBuilder(
              animation: _countAnim,
              builder: (context, _) {
                return Text(
                  '${_countAnim.value.toInt()}${widget.stat.suffix}',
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
              widget.stat.label,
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
