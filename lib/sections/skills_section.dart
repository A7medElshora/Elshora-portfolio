import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/animate_on_scroll.dart';
import '../widgets/section_title.dart';

class Skill {
  final String name;
  final double level; // 0.0 to 1.0
  final IconData icon;
  final Color color;

  const Skill({
    required this.name,
    required this.level,
    required this.icon,
    required this.color,
  });
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const List<Skill> _skills = [
    Skill(
        name: 'Flutter & Dart',
        level: 0.95,
        icon: Icons.phone_android,
        color: Color(0xFF02569B)),
    Skill(
        name: 'Firebase',
        level: 0.88,
        icon: Icons.cloud,
        color: Color(0xFFFFCA28)),
    Skill(
        name: 'REST APIs',
        level: 0.90,
        icon: Icons.api,
        color: Color(0xFF4CAF50)),
    Skill(
        name: 'State Management',
        level: 0.92,
        icon: Icons.account_tree,
        color: Color(0xFF6C63FF)),
    Skill(
        name: 'Git & GitHub',
        level: 0.85,
        icon: Icons.code,
        color: Color(0xFF333333)),
    Skill(
        name: 'UI/UX Design',
        level: 0.80,
        icon: Icons.brush,
        color: Color(0xFFE91E63)),
    Skill(
        name: 'WebSocket / SignalR',
        level: 0.82,
        icon: Icons.wifi,
        color: Color(0xFF00BCD4)),
    Skill(
        name: 'Google Play Deploy',
        level: 0.90,
        icon: Icons.store,
        color: Color(0xFF3DDC84)),
  ];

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
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth > 800 ? 2 : 1;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 40,
                      mainAxisExtent: 70,
                    ),
                    itemCount: _skills.length,
                    itemBuilder: (context, index) {
                      return AnimateOnScroll(
                        delay: Duration(milliseconds: index * 100),
                        child: _SkillBar(skill: _skills[index], isDark: isDark),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkillBar extends StatefulWidget {
  final Skill skill;
  final bool isDark;

  const _SkillBar({required this.skill, required this.isDark});

  @override
  State<_SkillBar> createState() => _SkillBarState();
}

class _SkillBarState extends State<_SkillBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progressAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _progressAnim = Tween<double>(begin: 0.0, end: widget.skill.level).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    // Start after a small delay for staggered effect
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(widget.skill.icon, size: 20, color: widget.skill.color),
            const SizedBox(width: 10),
            Text(
              widget.skill.name,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: widget.isDark ? Colors.white : const Color(0xFF1A1A2E),
              ),
            ),
            const Spacer(),
            AnimatedBuilder(
              animation: _progressAnim,
              builder: (context, _) {
                return Text(
                  '${(_progressAnim.value * 100).toInt()}%',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: widget.skill.color,
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
        AnimatedBuilder(
          animation: _progressAnim,
          builder: (context, _) {
            return Container(
              height: 8,
              decoration: BoxDecoration(
                color: widget.isDark
                    ? Colors.white.withOpacity(0.06)
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: _progressAnim.value,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          widget.skill.color,
                          widget.skill.color.withOpacity(0.6),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: widget.skill.color.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
