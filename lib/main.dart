import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'l10n/app_localizations.dart';
import 'theme/app_theme.dart';
import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/skills_section.dart';
import 'sections/stats_section.dart';
import 'sections/projects_section.dart';
import 'sections/contact_section.dart';
import 'sections/footer_section.dart';

import 'injector.dart' as di;
import 'features/portfolio/presentation/cubit/portfolio_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  final prefs = await SharedPreferences.getInstance();
  final isDarkMode = prefs.getBool('isDarkMode') ?? false;
  final locale = prefs.getString('locale') ?? 'en';

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<PortfolioCubit>()..getAllData()),
      ],
      child: MyApp(initialDarkMode: isDarkMode, initialLocale: locale),
    ),
  );
}

class MyApp extends StatefulWidget {
  final bool initialDarkMode;
  final String initialLocale;
  const MyApp(
      {super.key, required this.initialDarkMode, required this.initialLocale});
  @override
  _MyAppState createState() => _MyAppState();
  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();
}

class _MyAppState extends State<MyApp> {
  late bool isDarkMode;
  late String locale;
  bool _isSwitching = false;

  @override
  void initState() {
    super.initState();
    isDarkMode = widget.initialDarkMode;
    locale = widget.initialLocale;
  }

  Future<void> toggleTheme() async {
    setState(() => _isSwitching = true);
    await Future.delayed(const Duration(milliseconds: 200));
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isDarkMode = !isDarkMode;
      prefs.setBool('isDarkMode', isDarkMode);
      _isSwitching = false;
    });
  }

  Future<void> toggleLanguage() async {
    setState(() => _isSwitching = true);
    await Future.delayed(const Duration(milliseconds: 200));
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      locale = locale == 'en' ? 'ar' : 'en';
      prefs.setString('locale', locale);
      _isSwitching = false;
    });
  }

  bool get isSwitching => _isSwitching;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ahmed ElSHORA Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      locale: Locale(locale),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('ar')],
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});
  @override
  _PortfolioPageState createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  bool _showBackToTop = false;
  double _scrollOffset = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final offset = _scrollController.offset;
      setState(() {
        _showBackToTop = offset > 300;
        _scrollOffset = offset;
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOutCubic);
    }
  }

  static void _launchCV() async {
    const url =
        'https://drive.google.com/file/d/18Mm_509fDsNvbPDBDAaQUmJWWwtYOS5K/view?usp=drive_link';
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Main scrollable content
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(key: _heroKey),
                const StatsSection(),
                AboutSection(key: _aboutKey),
                SkillsSection(key: _skillsKey),
                ProjectsSection(key: _projectsKey),
                ContactSection(key: _contactKey),
                const FooterSection(),
              ],
            ),
          ),
          // Floating navigation bar
          _buildFloatingNav(context, isDark, isMobile, l10n, isArabic),
        ],
      ),
      // Back to top FAB
      floatingActionButton: AnimatedSlide(
        duration: const Duration(milliseconds: 300),
        offset: _showBackToTop ? Offset.zero : const Offset(0, 2),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: _showBackToTop ? 1.0 : 0.0,
          child: FloatingActionButton(
            onPressed: () => _scrollController.animateTo(0,
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOutCubic),
            backgroundColor: AppColors.primaryLight,
            elevation: 8,
            child: const Icon(Icons.keyboard_arrow_up_rounded,
                color: Colors.white, size: 28),
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingNav(BuildContext context, bool isDark, bool isMobile,
      AppLocalizations l10n, bool isArabic) {
    // Show glass nav bar after some scrolling or always on desktop
    final showSolidNav = _scrollOffset > 100;

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 12 : 24,
          vertical: isMobile ? 8 : 12,
        ),
        decoration: BoxDecoration(
          color: showSolidNav
              ? (isDark
                  ? const Color(0xFF0D0D1A).withOpacity(0.92)
                  : Colors.white.withOpacity(0.92))
              : Colors.transparent,
          boxShadow: showSolidNav
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.3 : 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: SafeArea(
          bottom: false,
          child: Row(
            children: [
              // Logo / Name
              GestureDetector(
                onTap: () => _scrollTo(_heroKey),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'A',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    if (!isMobile) ...[
                      const SizedBox(width: 10),
                      Text(
                        'Ahmed ElSHORA',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color:
                              isDark ? Colors.white : const Color(0xFF1A1A2E),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const Spacer(),
              // Navigation items (desktop)
              if (!isMobile) ...[
                _NavItem(l10n.aboutMeTitle, () => _scrollTo(_aboutKey), isDark),
                _NavItem(isArabic ? 'المهارات' : 'Skills',
                    () => _scrollTo(_skillsKey), isDark),
                _NavItem(l10n.myProjectsTitle, () => _scrollTo(_projectsKey),
                    isDark),
                _NavItem(
                    l10n.contactTitle, () => _scrollTo(_contactKey), isDark),
                const SizedBox(width: 8),
                // Theme toggle
                _IconBtn(
                  icon: isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  onTap: () => MyApp.of(context)?.toggleTheme(),
                  isDark: isDark,
                ),
                const SizedBox(width: 6),
                // Language toggle
                _IconBtn(
                  icon: Icons.translate_rounded,
                  label: isArabic ? 'EN' : 'AR',
                  onTap: () => MyApp.of(context)?.toggleLanguage(),
                  isDark: isDark,
                ),
                const SizedBox(width: 12),
                // CV Button
                GestureDetector(
                  onTap: _launchCV,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryLight.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      l10n.downloadCV,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
              // Mobile menu button
              if (isMobile) ...[
                _IconBtn(
                  icon: isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  onTap: () => MyApp.of(context)?.toggleTheme(),
                  isDark: isDark,
                ),
                const SizedBox(width: 6),
                _IconBtn(
                  icon: Icons.translate_rounded,
                  label: isArabic ? 'EN' : 'AR',
                  onTap: () => MyApp.of(context)?.toggleLanguage(),
                  isDark: isDark,
                ),
                const SizedBox(width: 6),
                _IconBtn(
                  icon: Icons.menu_rounded,
                  onTap: () => _showMobileMenu(context, isDark, l10n, isArabic),
                  isDark: isDark,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _showMobileMenu(
      BuildContext context, bool isDark, AppLocalizations l10n, bool isArabic) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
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
                  const SizedBox(height: 20),
                  _MobileMenuItem(
                    icon: Icons.person_outline_rounded,
                    label: l10n.aboutMeTitle,
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_aboutKey);
                    },
                    isDark: isDark,
                  ),
                  _MobileMenuItem(
                    icon: Icons.code_rounded,
                    label: isArabic ? 'المهارات' : 'Skills',
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_skillsKey);
                    },
                    isDark: isDark,
                  ),
                  _MobileMenuItem(
                    icon: Icons.folder_outlined,
                    label: l10n.myProjectsTitle,
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_projectsKey);
                    },
                    isDark: isDark,
                  ),
                  _MobileMenuItem(
                    icon: Icons.mail_outline_rounded,
                    label: l10n.contactTitle,
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_contactKey);
                    },
                    isDark: isDark,
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(
                      color: isDark
                          ? Colors.white.withOpacity(0.1)
                          : Colors.grey.shade200,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _MobileMenuItem(
                    icon: Icons.download_rounded,
                    label: l10n.downloadCV,
                    onTap: () {
                      Navigator.pop(context);
                      _launchCV();
                    },
                    isDark: isDark,
                    isAccent: true,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool isDark;

  const _NavItem(this.label, this.onTap, this.isDark);

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: _isHovered
                      ? AppColors.primaryLight
                      : (widget.isDark ? Colors.white70 : Colors.grey.shade700),
                ),
              ),
              const SizedBox(height: 2),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _isHovered ? 20 : 0,
                height: 2,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final String? label;
  final VoidCallback onTap;
  final bool isDark;

  const _IconBtn({
    required this.icon,
    this.label,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: label != null ? null : 36,
          height: 36,
          padding:
              label != null ? const EdgeInsets.symmetric(horizontal: 10) : null,
          decoration: BoxDecoration(
            color:
                isDark ? Colors.white.withOpacity(0.08) : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 18,
                  color: isDark ? Colors.white70 : Colors.grey.shade700),
              if (label != null) ...[
                const SizedBox(width: 4),
                Text(
                  label!,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white70 : Colors.grey.shade700,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDark;
  final bool isAccent;

  const _MobileMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isDark,
    this.isAccent = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: isAccent ? AppColors.primaryGradient : null,
                color: isAccent
                    ? null
                    : (isDark
                        ? Colors.white.withOpacity(0.06)
                        : Colors.grey.shade100),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 20,
                color: isAccent
                    ? Colors.white
                    : (isDark ? Colors.white60 : Colors.grey.shade600),
              ),
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isAccent
                    ? AppColors.primaryLight
                    : (isDark ? Colors.white : const Color(0xFF1A1A2E)),
              ),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: isDark ? Colors.white30 : Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}
