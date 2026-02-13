import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../widgets/animate_on_scroll.dart';
import '../widgets/section_title.dart';
import '../widgets/gradient_button.dart';
import '../l10n/app_localizations.dart';
import '../features/portfolio/presentation/cubit/portfolio_cubit.dart';
import '../features/portfolio/presentation/cubit/portfolio_state.dart';
import '../features/portfolio/data/models/portfolio_models.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  String _name = '', _email = '', _message = '';
  bool _isSubmitting = false;
  bool _submitted = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    try {
      final resp = await http.post(
        Uri.parse('https://formspree.io/f/xgvzyadj'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'name': _name,
          'email': _email,
          'message': _message,
          '_to': 'elshoraa14@gmail.com',
        }),
      );
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      final l10n = AppLocalizations.of(context)!;
      if (resp.statusCode == 200) {
        setState(() => _submitted = true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 8),
                Text(l10n.messageSent),
              ],
            ),
            backgroundColor: const Color(0xFF10B981),
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
        _formKey.currentState!.reset();
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) setState(() => _submitted = false);
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white),
                const SizedBox(width: 8),
                Text(l10n.messageFailed),
              ],
            ),
            backgroundColor: const Color(0xFFEF4444),
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: const Color(0xFFEF4444),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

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
                  title: l10n.contactTitle,
                  subtitle: isArabic
                      ? 'تواصل معي لأي استفسار أو مشروع'
                      : "Have a project in mind? Let's talk!",
                ),
              ),
              AnimateOnScroll(
                delay: const Duration(milliseconds: 200),
                child: isMobile
                    ? _buildMobileLayout(context, isDark, l10n, isArabic)
                    : _buildDesktopLayout(context, isDark, l10n, isArabic),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(
      BuildContext context, bool isDark, AppLocalizations l10n, bool isArabic) {
    return Row(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Contact info
        Expanded(
          flex: 4,
          child: _buildContactInfo(isDark, isArabic),
        ),
        const SizedBox(width: 48),
        // Form
        Expanded(
          flex: 5,
          child: _buildForm(isDark, l10n),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(
      BuildContext context, bool isDark, AppLocalizations l10n, bool isArabic) {
    return Column(
      children: [
        _buildContactInfo(isDark, isArabic),
        const SizedBox(height: 36),
        _buildForm(isDark, l10n),
      ],
    );
  }

  Widget _buildContactInfo(bool isDark, bool isArabic) {
    return BlocBuilder<PortfolioCubit, PortfolioState>(
      builder: (context, state) {
        String email = 'elshoraa14@gmail.com';
        String phone = '+201050815073';
        String location = isArabic ? 'القاهرة، مصر' : 'Cairo, Egypt';
        bool isLoading = true;

        if (state is PortfolioLoaded) {
          final info = state.personalInfo;
          if (info != null) {
            email = info.email ?? email;
            phone = info.phone ?? phone;
            location = info.location ?? location;
            isLoading = false;
          }
        } else if (state is PortfolioError) {
          isLoading = false;
        }

        final contacts = [
          _ContactItem(
            FontAwesomeIcons.envelope,
            isArabic ? 'البريد الإلكتروني' : 'Email',
            email,
            'mailto:$email',
          ),
          _ContactItem(
            FontAwesomeIcons.phone,
            isArabic ? 'الهاتف' : 'Phone',
            phone,
            'tel:$phone',
          ),
          _ContactItem(
            FontAwesomeIcons.whatsapp,
            'WhatsApp',
            phone,
            'https://wa.me/${phone.replaceAll('+', '')}',
          ),
          _ContactItem(
            FontAwesomeIcons.locationDot,
            isArabic ? 'العنوان' : 'Location',
            location,
            '',
          ),
        ];

        return Skeletonizer(
          enabled: isLoading && state is PortfolioLoading,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isArabic ? 'معلومات التواصل' : 'Get in Touch',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isArabic
                    ? 'لا تتردد في التواصل معي'
                    : "Don't hesitate to reach out!",
                style: TextStyle(
                  fontSize: 15,
                  color: isDark ? Colors.white54 : Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 28),
              ...contacts
                  .map((c) => _ContactInfoTile(contact: c, isDark: isDark)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildForm(bool isDark, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A2E) : const Color(0xFFF8F9FF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade100,
        ),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.grey.withOpacity(0.08),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
        ],
      ),
      child: _submitted
          ? _buildSuccessState(isDark)
          : Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _GradientTextField(
                    label: l10n.nameLabel,
                    hint: 'John Doe',
                    icon: Icons.person_outline_rounded,
                    isDark: isDark,
                    validator: (v) =>
                        (v == null || v.isEmpty) ? l10n.nameLabel : null,
                    onChanged: (v) => _name = v,
                  ),
                  const SizedBox(height: 20),
                  _GradientTextField(
                    label: l10n.emailLabel,
                    hint: 'john@example.com',
                    icon: Icons.email_outlined,
                    isDark: isDark,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.isEmpty) return l10n.emailLabel;
                      if (!RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$')
                          .hasMatch(v)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                    onChanged: (v) => _email = v,
                  ),
                  const SizedBox(height: 20),
                  _GradientTextField(
                    label: l10n.messageLabel,
                    hint: 'Tell me about your project...',
                    icon: Icons.message_outlined,
                    isDark: isDark,
                    maxLines: 5,
                    validator: (v) =>
                        (v == null || v.isEmpty) ? l10n.messageLabel : null,
                    onChanged: (v) => _message = v,
                  ),
                  const SizedBox(height: 28),
                  _isSubmitting
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryLight,
                          ),
                        )
                      : SizedBox(
                          width: double.infinity,
                          child: GradientButton(
                            text: l10n.sendMessage,
                            icon: Icons.send_rounded,
                            onPressed: _submit,
                          ),
                        ),
                ],
              ),
            ),
    );
  }

  Widget _buildSuccessState(bool isDark) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 40),
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF10B981), Color(0xFF34D399)],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(Icons.check_rounded, color: Colors.white, size: 40),
        ),
        const SizedBox(height: 24),
        Text(
          'Message Sent!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: isDark ? Colors.white : const Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Thank you for reaching out. I'll get back to you soon!",
          style: TextStyle(
            fontSize: 14,
            color: isDark ? Colors.white54 : Colors.grey.shade600,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}

class _ContactItem {
  final IconData icon;
  final String label;
  final String value;
  final String link;
  const _ContactItem(this.icon, this.label, this.value, this.link);
}

class _ContactInfoTile extends StatelessWidget {
  final _ContactItem contact;
  final bool isDark;

  const _ContactInfoTile({required this.contact, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: contact.link.isNotEmpty
            ? () async {
                final uri = Uri.parse(contact.link);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              }
            : null,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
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
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: FaIcon(contact.icon, color: Colors.white, size: 18),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contact.label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isDark ? Colors.white38 : Colors.grey.shade500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      contact.value,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                      ),
                    ),
                  ],
                ),
              ),
              if (contact.link.isNotEmpty)
                Icon(
                  Icons.open_in_new_rounded,
                  size: 16,
                  color: isDark ? Colors.white38 : Colors.grey.shade400,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final IconData icon;
  final bool isDark;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  const _GradientTextField({
    required this.label,
    this.hint,
    required this.icon,
    required this.isDark,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white70 : const Color(0xFF4A4A6A),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          onChanged: onChanged,
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xFF1A1A2E),
            fontSize: 15,
          ),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: maxLines == 1
                ? Padding(
                    padding: const EdgeInsets.only(left: 12, right: 8),
                    child: Icon(icon, size: 20, color: AppColors.primaryLight),
                  )
                : null,
            filled: true,
            fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.shade200,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.shade200,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: AppColors.primaryLight,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFEF4444)),
            ),
          ),
        ),
      ],
    );
  }
}
