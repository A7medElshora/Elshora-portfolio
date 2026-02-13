import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../theme/app_theme.dart';
import '../widgets/particle_background.dart';
import '../widgets/gradient_button.dart';
import '../l10n/app_localizations.dart';
import '../features/portfolio/presentation/cubit/portfolio_cubit.dart';
import '../features/portfolio/presentation/cubit/portfolio_state.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _floatController;
  late Animation<double> _fadeAnim;
  late Animation<double> _floatAnim;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..forward();

    _floatController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnim = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _floatAnim = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _floatController.dispose();
    super.dispose();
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
    final screenHeight = MediaQuery.of(context).size.height;
    final isMobile = screenWidth < 768;
    final isTablet = screenWidth >= 768 && screenWidth < 1100;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: isMobile ? screenHeight * 0.85 : screenHeight * 0.92,
      ),
      decoration: BoxDecoration(
        gradient: isDark
            ? const LinearGradient(
                colors: [
                  Color(0xFF0F0C29),
                  Color(0xFF1A1A3E),
                  Color(0xFF0D0D1A)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : const LinearGradient(
                colors: [
                  Color(0xFFF0F2FF),
                  Color(0xFFE8EAFF),
                  Color(0xFFF8F9FF)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
      ),
      child: Stack(
        children: [
          // Particle background
          Positioned.fill(
            child: ParticleBackground(isDark: isDark, particleCount: 40),
          ),
          // Gradient orbs
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primaryLight.withOpacity(0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -80,
            left: -80,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.accent.withOpacity(0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Content
          SafeArea(
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 1200),
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 24 : 48,
                  vertical: isMobile ? 40 : 60,
                ),
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: isMobile
                      ? _buildMobileLayout(context, isDark, l10n)
                      : _buildDesktopLayout(context, isDark, l10n, isTablet),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(
      BuildContext context, bool isDark, AppLocalizations l10n, bool isTablet) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Row(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 3,
          child: _buildTextContent(context, isDark, l10n, false),
        ),
        SizedBox(width: isTablet ? 40 : 60),
        Expanded(
          flex: 2,
          child: AnimatedBuilder(
            animation: _floatAnim,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _floatAnim.value),
                child: child,
              );
            },
            child: _buildProfileImage(context, isDark, isTablet ? 260 : 320),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: _floatAnim,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _floatAnim.value),
              child: child,
            );
          },
          child: _buildProfileImage(context, isDark, 180),
        ),
        const SizedBox(height: 36),
        _buildTextContent(context, isDark, l10n, true),
      ],
    );
  }

  Widget _buildProfileImage(BuildContext context, bool isDark, double size) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryLight.withOpacity(0.3),
            blurRadius: 40,
            spreadRadius: 5,
          ),
        ],
      ),
      padding: const EdgeInsets.all(4),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
            width: 4,
          ),
        ),
        child: ClipOval(
          child: Image.asset(
            'assets/images/me.jpg',
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? Colors.grey[850] : Colors.grey[200],
                ),
                child: Icon(
                  Icons.person,
                  size: size * 0.4,
                  color: isDark ? Colors.white24 : Colors.grey,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTextContent(
      BuildContext context, bool isDark, AppLocalizations l10n, bool isMobile) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final align = isMobile
        ? CrossAxisAlignment.center
        : (isArabic ? CrossAxisAlignment.end : CrossAxisAlignment.start);
    final textAlign = isMobile
        ? TextAlign.center
        : (isArabic ? TextAlign.right : TextAlign.left);

    return BlocBuilder<PortfolioCubit, PortfolioState>(
      builder: (context, state) {
        String bio = l10n.aboutMeContent;
        bool isLoading = true;

        if (state is PortfolioLoaded) {
          final info = state.personalInfo;
          if (info != null) {
            bio = isArabic ? (info.bioAr ?? bio) : (info.bioEn ?? bio);
            isLoading = false;
          }
        } else if (state is PortfolioError) {
          isLoading = false;
        }

        return Column(
          crossAxisAlignment: align,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Greeting
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: AppColors.primaryLight.withOpacity(0.2),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('👋', style: TextStyle(fontSize: isMobile ? 18 : 22)),
                  const SizedBox(width: 8),
                  Text(
                    isArabic ? 'مرحباً، أنا' : "Hello, I'm",
                    style: TextStyle(
                      color: AppColors.primaryLight,
                      fontSize: isMobile ? 14 : 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Name
            Text(
              'Ahmed ElSHORA',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: isMobile ? 36 : 52,
                    height: 1.1,
                  ),
              textAlign: textAlign,
            ),
            const SizedBox(height: 16),
            // Animated role text
            SizedBox(
              height: isMobile ? 32 : 40,
              child: DefaultTextStyle(
                style: TextStyle(
                  fontSize: isMobile ? 20 : 28,
                  fontWeight: FontWeight.w600,
                  color: AppColors.accent,
                ),
                textAlign: textAlign,
                child: AnimatedTextKit(
                  repeatForever: true,
                  pause: const Duration(milliseconds: 1500),
                  animatedTexts: [
                    TypewriterAnimatedText(
                      isArabic ? 'مطور Flutter' : 'Flutter Developer',
                      speed: const Duration(milliseconds: 80),
                    ),
                    TypewriterAnimatedText(
                      isArabic ? 'مطور تطبيقات موبايل' : 'Mobile App Developer',
                      speed: const Duration(milliseconds: 80),
                    ),
                    TypewriterAnimatedText(
                      isArabic ? 'مطور Full-Stack' : 'Full-Stack Developer',
                      speed: const Duration(milliseconds: 80),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Brief description
            Skeletonizer(
              enabled: isLoading && state is PortfolioLoading,
              child: Text(
                bio.length > 200 ? '${bio.substring(0, 200)}...' : bio,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: isMobile ? 14 : 16,
                      height: 1.7,
                      color: isDark ? Colors.white60 : Colors.grey.shade600,
                    ),
                textAlign: textAlign,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 32),
            // CTA Buttons
            Wrap(
              alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
              spacing: 16,
              runSpacing: 12,
              children: [
                GradientButton(
                  text: l10n.downloadCV,
                  icon: Icons.download_rounded,
                  onPressed: () => _launchUrl(
                    'https://drive.google.com/file/d/18Mm_509fDsNvbPDBDAaQUmJWWwtYOS5K/view?usp=drive_link',
                  ),
                ),
                _OutlinedButton(
                  text: l10n.contactTitle,
                  icon: Icons.mail_outline_rounded,
                  onPressed: () {
                    // Scroll to contact will be handled by parent
                  },
                  isDark: isDark,
                ),
              ],
            ),
            const SizedBox(height: 36),
            // Social icons
            _buildSocialIcons(isDark),
          ],
        );
      },
    );
  }

  Widget _buildSocialIcons(bool isDark) {
    final socials = [
      _SocialItem(FontAwesomeIcons.github, 'https://github.com/A7medElshora/',
          'GitHub'),
      _SocialItem(
          FontAwesomeIcons.linkedin,
          'https://www.linkedin.com/in/ahmed-elshora-a445aa20b?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app',
          'LinkedIn'),
      _SocialItem(
          FontAwesomeIcons.whatsapp, 'https://wa.me/+201050815073', 'WhatsApp'),
      _SocialItem(FontAwesomeIcons.facebook,
          'https://www.facebook.com/share/1CGC3M71Jf/', 'Facebook'),
      _SocialItem(FontAwesomeIcons.xTwitter, 'https://x.com/', 'Twitter'),
      _SocialItem(
          FontAwesomeIcons.instagram,
          'https://www.instagram.com/elshora__?igsh=Y3pqM2x3cDgwbmQy',
          'Instagram'),
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: socials.map((social) {
        return Tooltip(
          message: social.label,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => _launchUrl(social.url),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.06)
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.grey.shade200,
                  ),
                ),
                child: Center(
                  child: FaIcon(
                    social.icon,
                    size: 18,
                    color: isDark ? Colors.white70 : Colors.grey.shade700,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _SocialItem {
  final IconData icon;
  final String url;
  final String label;
  _SocialItem(this.icon, this.url, this.label);
}

class _OutlinedButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback onPressed;
  final bool isDark;

  const _OutlinedButton({
    required this.text,
    this.icon,
    required this.onPressed,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(0.2)
                : AppColors.primaryLight.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon,
                  size: 20,
                  color: isDark ? Colors.white70 : AppColors.primaryLight),
              const SizedBox(width: 10),
            ],
            Text(
              text,
              style: TextStyle(
                color: isDark ? Colors.white70 : AppColors.primaryLight,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
