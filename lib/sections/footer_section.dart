import 'package:elshora_portfolio/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/api/goatcounter_service.dart';
import '../theme/app_theme.dart';

class FooterSection extends StatefulWidget {
  const FooterSection({super.key});

  @override
  State<FooterSection> createState() => _FooterSectionState();
}

class _FooterSectionState extends State<FooterSection> {
  late final Future<String?> _countFuture;

  @override
  void initState() {
    super.initState();
    _countFuture = GoatCounterService().fetchPortfolioCount();
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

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
        vertical: 40,
      ),
      decoration: BoxDecoration(
        gradient: isDark
            ? const LinearGradient(
                colors: [Color(0xFF0D0D1A), Color(0xFF1A1A2E)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )
            : const LinearGradient(
                colors: [Color(0xFFF0F2FF), Color(0xFFE8EAFF)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
        border: Border(
          top: BorderSide(
            color:
                isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
          ),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              // Social icons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _FooterSocialIcon(FontAwesomeIcons.github,
                      () => _launchUrl('https://github.com/A7medElshora/')),
                  _FooterSocialIcon(
                      FontAwesomeIcons.linkedin,
                      () => _launchUrl(
                          'https://www.linkedin.com/in/ahmed-elshora-a445aa20b?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app')),
                  _FooterSocialIcon(FontAwesomeIcons.whatsapp,
                      () => _launchUrl('https://wa.me/+201050815073')),
                  _FooterSocialIcon(
                      FontAwesomeIcons.facebook,
                      () => _launchUrl(
                          'https://www.facebook.com/share/1CGC3M71Jf/')),
                  _FooterSocialIcon(FontAwesomeIcons.xTwitter,
                      () => _launchUrl('https://x.com/')),
                ],
              ),
              const SizedBox(height: 20),
              // Gradient divider
              Container(
                width: 100,
                height: 2,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              _VisitorCount(countFuture: _countFuture, isDark: isDark),
              const SizedBox(height: 20),
              // Copyright
              Text(
                isArabic
                    ? '© 2025 أحمد الشوره. جميع الحقوق محفوظة.'
                    : '© 2025 Ahmed ElSHORA. All rights reserved.',
                style: TextStyle(
                  fontSize: 13,
                  color: isDark ? Colors.white38 : Colors.grey.shade500,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isArabic ? 'صُنع بـ ' : 'Made with ',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.white30 : Colors.grey.shade400,
                    ),
                  ),
                  const Text('❤️', style: TextStyle(fontSize: 12)),
                  Text(
                    isArabic ? ' باستخدام Flutter' : ' using Flutter',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.white30 : Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VisitorCount extends StatelessWidget {
  final Future<String?> countFuture;
  final bool isDark;

  const _VisitorCount({required this.countFuture, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context)!.portfolioVisits;

    return FutureBuilder<String?>(
      future: countFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError ||
            (snapshot.connectionState == ConnectionState.done &&
                snapshot.data == null)) {
          return Container(
            constraints: const BoxConstraints(minWidth: 150, minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.05)
                  : Colors.white.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.grey.shade200,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.visibility_rounded,
                    size: 16,
                    color: isDark ? Colors.white60 : Colors.grey.shade600),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.white54 : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          );
        }

        return Container(
          constraints: const BoxConstraints(minWidth: 150, minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.05)
                : Colors.white.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : Colors.grey.shade200,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.visibility_rounded,
                  size: 16,
                  color: isDark ? Colors.white60 : Colors.grey.shade600),
              const SizedBox(width: 8),
              if (snapshot.connectionState != ConnectionState.done)
                SizedBox(
                  width: 34,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: isDark ? Colors.white54 : Colors.grey.shade500,
                  ),
                )
              else ...[
                Text(
                  snapshot.data!,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.white54 : Colors.grey.shade600,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _FooterSocialIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _FooterSocialIcon(this.icon, this.onTap);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: FaIcon(
                icon,
                size: 16,
                color: isDark ? Colors.white54 : Colors.grey.shade600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
