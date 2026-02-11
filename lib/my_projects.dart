import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:skeletonizer/skeletonizer.dart'; // لدعم Skeletonizer
import 'l10n/app_localizations.dart';
import 'main.dart'; // للوصول إلى MyApp.of(context)

// =========================
// نموذج Project محدث
// - يحتوي على خصائص أساسية للمشروع مع دعم للوصف القصير والطويل بناءً على اللغة
// =========================
class Project {
  final String name;
  final String link;
  final List<String> imageAssets;
  final bool published;

  Project({
    required this.name,
    this.link = '',
    this.imageAssets = const [],
    this.published = false,
  });

  // وصف مختصر يُعرض في الكارت
  String getShortDescription(AppLocalizations? l10n) {
    switch (name) {
      case 'M3ahed.com':
        return l10n?.m3ashedDescription ??
            'An educational app providing Arabic learning content (Published 2019-2023).';
      case 'El-Gahrib in Biology':
        return l10n?.elGahribDescription ??
            'Biology app for Mr. Adel El-Gharib — videos, docs, chat, exams, notifications.';
      case 'Egy Health Trip':
        return l10n?.egyHealthDescription ??
            'Medical tourism app for Egypt: places, centers, bookings, ads, notifications.';
      case 'Bio_Mahmoud_Eid':
        return l10n?.bioMahmoudDescription ??
            'Medical tourism application with locations, bookings, and specialties.';
      case 'CRM':
        return l10n?.crmDescription ??
            'CRM: organizational app for TabibSoft to manage tasks and operations.';
      case 'Doctory Clinic':
        return l10n?.doctoryClinicDescription ??
            'Custom app for clinics and hospitals (e.g., Dr. Uhud Abdel Azim – Pediatrics).';
      case 'Baby Hub':
        return l10n?.babyHubDescription ??
            'Newborn awareness app with chat, notifications, and social login.';
      case 'El Najar':
        return l10n?.elNajarDescription ??
            'App for Bin Al-Najjar sales reps with PDF printing, cabinet management, and more.';
      case 'Spectra':
        return l10n?.spectraDescription ??
            'App for Dr. Ehab Al-Imam Hospital with integrated chat and notifications.';
      case 'Stranger Biology':
        return l10n?.strangerBiologyDescription ??
            'Online education app for biology and chemistry (live video, exams, etc.).';
      case 'Shifa Call':
        return l10n?.shifaCallDescription ??
            'For Dr. Ahmed Dabour Hospitals – supports online consultation, booking, and payments.';
      case 'Doctors Shifa Call':
        return l10n?.doctorsShifaCallDescription ??
            'Companion app for doctors to manage appointments and schedules.';
      case 'Graduation Project (Tilapia ML)':
        return l10n?.graduationProjectDescription ??
            'Graduation Project (2022): A mobile application using Flutter and machine learning to detect and diagnose diseased tilapia fish using the phone\'s camera or previously captured images.';
      default:
        return '';
    }
  }

  // وصف طويل/تفاصيل
  String getDetails(AppLocalizations? l10n) {
    switch (name) {
      case 'M3ahed.com':
        return l10n?.m3ashedLongDescription ??
            '''M3ahed.com: An Educational App developed and published on Google Play (2019-2023).
This program provides accessible learning resources, covering diverse subjects to support users’ educational needs. Its Arabic content aims to make quality education more available to Arabic-speaking learners, enhancing their learning experience through a language they are comfortable with.''';
      case 'El-Gahrib in Biology':
        return l10n?.elGahribLongDescription ??
            '''El-Gahrib_in_Biology: App For Mr. Adel El-Gharib so his students can view videos and documents in Biology, chat with the teacher, comment on videos/documents, do exams and receive notifications.''';
      case 'Egy Health Trip':
        return l10n?.egyHealthLongDescription ??
            '''Egy-Health-Trip: An application for medical tourism in Egypt with many features such as tourist places, locations of treatment centers, booking examinations, advertisements, notifications, and various medical specialties.''';
      case 'Bio_Mahmoud_Eid':
        return l10n?.bioMahmoudLongDescription ??
            '''Bio_Mahmoud_Eid: App for medical services/medical tourism with places, centers, booking examinations, notifications, and specialties.''';
      case 'CRM':
        return l10n?.crmLongDescription ??
            '''CRM: TabibSoft's organizational application for engineers, management, and everyone working in the company to know the required tasks and other things.''';
      case 'Doctory Clinic':
        return l10n?.doctoryClinicLongDescription ??
            '''Doctory Clinic: Custom app for clinics and hospitals (e.g., Dr. Uhud Abdel Azim – Pediatrics). Supports patient management, appointments, and more. Published with 1+ downloads, rated for Everyone.''';
      case 'Baby Hub':
        return l10n?.babyHubLongDescription ??
            '''Baby Hub: Newborn awareness app with chat, notifications, and social login. Provides educational content for new parents.''';
      case 'El Najar':
        return l10n?.elNajarLongDescription ??
            '''El Najar: App for Bin Al-Najjar sales reps with PDF printing, cabinet management, inventory tracking, and more features for field operations.''';
      case 'Spectra':
        return l10n?.spectraLongDescription ??
            '''Spectra: App for Dr. Ehab Al-Imam Hospital with integrated chat, notifications, patient records, and appointment scheduling.''';
      case 'Stranger Biology':
        return l10n?.strangerBiologyLongDescription ??
            '''Stranger Biology: Online education app for biology and chemistry (live video, exams, quizzes, interactive content, etc.).''';
      case 'Shifa Call':
        return l10n?.shifaCallLongDescription ??
            '''Shifa Call: For Dr. Ahmed Dabour Hospitals – supports online consultation, booking, payments, video calls, and patient-doctor communication. Published with 5+ downloads, rated for 3+.''';
      case 'Doctors Shifa Call':
        return l10n?.doctorsShifaCallLongDescription ??
            '''Doctors Shifa Call: Companion app for doctors to manage appointments, schedules, patient interactions, and hospital workflows.''';
      case 'Graduation Project (Tilapia ML)':
        return l10n?.graduationProjectLongDescription ??
            '''Graduation Project (2022): A mobile application using Flutter and machine learning to detect and diagnose diseased tilapia fish using the phone's camera or previously captured images. Includes image processing and AI model integration.''';
      default:
        return '';
    }
  }
}

// =========================
// قائمة المشاريع - مقسمة إلى فئات للتنظيم
// - Published Projects: التطبيقات المنشورة على Google Play
// - Dev Projects: التطبيقات تحت التطوير أو غير المنشورة (مع إعادة ترتيب Spectra وCRM ليكونا آخرين)
// =========================

// === Published Projects ===
final List<Project> publishedProjects = [
  Project(
    name: 'M3ahed.com',
    link:
        'https://play.google.com/store/apps/details?id=com.muzamna.m3ahd&pli=1',
    imageAssets: [
      'assets/images/m3ahed_ (1).png',
      'assets/images/m3ahed_ (2).png',
      'assets/images/m3ahed_ (3).png',
      'assets/images/m3ahed_ (4).png',
      'assets/images/m3ahed_ (5).png',
      'assets/images/m3ahedLogo.png',
    ],
    published: true,
  ),
  Project(
    name: 'El-Gahrib in Biology',
    link:
        'https://play.google.com/store/apps/details?id=com.tabibsoft.hesham_osman.stranger_in_biology&pcampaignid=web_share',
    imageAssets: [
      'assets/images/elghareb (1).png',
      'assets/images/elghareb (2).png',
      'assets/images/elghareb (3).png',
      'assets/images/elghareb (4).png',
      'assets/images/elghareb (5).png',
      'assets/images/elghareb (6).png',
      'assets/images/elghareb (7).png',
      'assets/images/elghareb (8).png',
    ],
    published: true,
  ),
  Project(
    name: 'Egy Health Trip',
    link:
        'https://play.google.com/store/apps/details?id=com.tabibsoft.egyhealthtrip',
    imageAssets: [
      'assets/images/egyHealth (1).png',
      'assets/images/egyHealth (2).png',
      'assets/images/egyHealth (3).png',
      'assets/images/egyHealth (4).png',
      'assets/images/egyHealth (5).png',
      'assets/images/egyHealth (6).png',
      'assets/images/egyHealth (7).png',
    ],
    published: true,
  ),
  Project(
    name: 'Bio_Mahmoud_Eid',
    link:
        'https://play.google.com/store/apps/details?id=com.tabibsoft.elbiology&pcampaignid=web_share',
    imageAssets: [
      'assets/images/mahmoudEid (1).png',
      'assets/images/mahmoudEid (2).png',
      'assets/images/mahmoudEid (3).png',
      'assets/images/mahmoudEid (4).png',
      'assets/images/mahmoudEid (5).png',
      'assets/images/mahmoudEid (6).png',
      'assets/images/mahmoudEid (7).png',
      'assets/images/mahmoudEid (8).png',
    ],
    published: true,
  ),
  // إضافة Doctory Clinic كمشروع منشور مع الرابط الجديد
  Project(
    name: 'Doctory Clinic',
    link: 'https://play.google.com/store/apps/details?id=com.doctory_clinic',
    imageAssets: [
      'assets/images/doctory (1).png',
      'assets/images/doctory (2).png',
      'assets/images/doctory (3).png',
      'assets/images/doctory (4).png',
    ],
    published: true,
  ),
  Project(
    name: 'Shifa Call',
    link:
        'https://play.google.com/store/apps/details?id=com.tabibsoft.shifaCall_patients',
    imageAssets: [
      'assets/images/shifaPatient (1).png',
      'assets/images/shifaPatient (2).png',
      'assets/images/shifaPatient (3).png',
      'assets/images/shifaPatient (4).png',
      'assets/images/shifaPatient (5).png',
      'assets/images/shifaPatient (6).png',
      'assets/images/shifaPatient (7).png',
      'assets/images/shifaPatient (8).png',
      'assets/images/shifaPatient (9).png',
    ],
    published: true,
  ),
  Project(
    name: 'Doctors Shifa Call',
    link:
        'https://play.google.com/store/apps/details?id=com.tabibsoft.shifa_doctors',
    imageAssets: [
      'assets/images/shifadoctors (1).png',
      'assets/images/shifadoctors (2).png',
      'assets/images/shifadoctors (3).png',
      'assets/images/shifadoctors (4).png',
      'assets/images/shifadoctors (5).png',
      'assets/images/shifadoctors (6).png',
    ],
    published: true,
  ),
];

// === Unpublished / In-development Projects ===
// - إعادة ترتيب: Spectra وCRM آخرين في القائمة ليكونا آخر تطبيقين في العرض الكلي
final List<Project> devProjects = [
  Project(
    name: 'Baby Hub',
    imageAssets: [
      'assets/images/babyhub.png',
      'assets/images/babyhub.png',
      'assets/images/babyhub.png',
    ],
    published: false,
  ),
  Project(
    name: 'El Najar',
    imageAssets: [
      'assets/images/najar (1).png',
      'assets/images/najar (2).png',
      'assets/images/najar (3).png',
      'assets/images/najar (4).png',
      'assets/images/najar (5).png',
      'assets/images/najar (6).png',
      'assets/images/najar (7).png',
      'assets/images/najar (8).png',
      'assets/images/najar (9).png',
    ],
    published: false,
  ),
  Project(
    name: 'Stranger Biology',
    imageAssets: [
      'assets/images/elghareb (1).png',
      'assets/images/elghareb (2).png',
      'assets/images/elghareb (3).png',
      'assets/images/elghareb (4).png',
      'assets/images/elghareb (5).png',
      'assets/images/elghareb (6).png',
      'assets/images/elghareb (7).png',
      'assets/images/elghareb (8).png',
    ],
    published: false,
  ),

  Project(
    name: 'Graduation Project (Tilapia ML)',
    imageAssets: [
      'assets/images/fentie (1).png',
      'assets/images/fentie (2).png',
      'assets/images/fentie (3).png',
      'assets/images/fentie (4).png',
      'assets/images/fentie (5).png',
      'assets/images/fentie (6).png',
    ],
    published: false,
  ),
  // Spectra كثاني آخر
  Project(
    name: 'Spectra',
    imageAssets: [],
    published: false,
  ),
  // CRM كآخر
  Project(
    name: 'CRM',
    imageAssets: [],
    published: false,
  ),
];

// === All projects combined (يسهل المرور عليها في الواجهة) ===
final List<Project> projects = [...publishedProjects, ...devProjects];

// =========================
// ويدجت MyProjects - يعرض حتى 6 كروت ويعرض زر المزيد إذا يوجد مشاريع أكثر
// - Responsive design مع دعم للشاشات المختلفة
// =========================
class MyProjects extends StatelessWidget {
  const MyProjects({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final displayCount = projects.length > 6 ? 6 : projects.length;

    // responsive grid columns for the compact list (on page)
    final crossCount = screenWidth >= 1200
        ? 3
        : screenWidth >= 800
            ? 2
            : 1;
    final childAspectRatio = screenWidth > 1200
        ? 1.05
        : screenWidth > 800
            ? 1.05
            : 0.95;

    return Container(
      padding: EdgeInsets.all(screenWidth * 0.03),
      color: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF0B1020)
          : const Color(0xFFF4F6FF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n?.myProjectsTitle ?? 'Projects',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: screenWidth > 800
                      ? 32
                      : screenWidth > 600
                          ? 28
                          : 24,
                  fontWeight: FontWeight.bold,
                ),
          ),
          SizedBox(height: screenHeight * 0.02),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayCount,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossCount,
              childAspectRatio: childAspectRatio,
              crossAxisSpacing: screenWidth * 0.03,
              mainAxisSpacing: screenHeight * 0.03,
            ),
            itemBuilder: (context, index) {
              return ProjectCard(project: projects[index]);
            },
          ),
          if (projects.length > 6) ...[
            SizedBox(height: screenHeight * 0.02),
            Center(
              child: ElevatedButton(
                onPressed: () => _openAllProjectsSheet(context),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.06,
                    vertical: screenHeight * 0.015,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(screenWidth * 0.02),
                  ),
                ),
                child: Text(l10n?.viewProject ?? 'More Projects'),
              ),
            )
          ]
        ],
      ),
    );
  }

  // فتح نافذة عرض كل المشاريع (Dialog على الويب، Bottom Sheet على الموبايل)
  void _openAllProjectsSheet(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // نفتح Dialog على الويب / شاشات واسعة لتجربة أفضل
    if (kIsWeb || screenWidth > 1100) {
      showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.06, vertical: screenHeight * 0.04),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 1200,
                maxHeight: screenHeight * 0.9,
              ),
              child: const AllProjectsContent(useDraggable: false),
            ),
          );
        },
      );
    } else {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => const AllProjectsSheet(),
      );
    }
  }
}

// =========================
// ويدجت ProjectCard (معدَّل: النص لا يزيد عن سطرين مع ...)
// - يعرض صورة، اسم، وصف قصير، وحالة النشر
// =========================
class ProjectCard extends StatelessWidget {
  final Project project;
  const ProjectCard({super.key, required this.project});

  void _showProjectDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ProjectDetailsSheet(project: project),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: () => _showProjectDetails(context),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(screenWidth * 0.03)),
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // صورة بنِسبٍ متناسبة داخل الكارت
              if (project.imageAssets.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(screenWidth * 0.02),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.asset(
                      project.imageAssets.first,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: const Center(
                            child: Icon(Icons.broken_image, size: 40),
                          ),
                        );
                      },
                    ),
                  ),
                )
              else
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    color: Colors.grey[200],
                    child: const Center(
                      child: Icon(Icons.image_not_supported, size: 40),
                    ),
                  ),
                ),

              SizedBox(height: screenHeight * 0.015),
              Text(
                project.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: screenWidth > 800
                          ? 20
                          : screenWidth > 600
                              ? 18
                              : 16,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(
                project.getShortDescription(l10n),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: screenWidth > 800
                          ? 15
                          : screenWidth > 600
                              ? 14
                              : 13,
                      color: Colors.grey[700],
                    ),
                maxLines: 2, // النص لا يزيد عن سطرين
                overflow: TextOverflow.ellipsis, // إضافة ... للنص الزائد
              ),
              const Spacer(),

              // عرض حالة النشر فقط (بدون زر)
              if (project.published)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.02,
                    vertical: screenHeight * 0.008,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(screenWidth * 0.02),
                  ),
                  child: Text(
                    'Published',
                    style: TextStyle(
                      color: Colors.green[800],
                      fontSize: screenWidth > 600 ? 13 : 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================
// Bottom sheet لعرض كل المشاريع
// - بوتوم شيت ريسبونسيف مع أقصى 3 كروت في الصف
// =========================
class AllProjectsSheet extends StatelessWidget {
  const AllProjectsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.9,
      minChildSize: 0.45,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return AllProjectsContent(
            useDraggable: true, externalController: scrollController);
      },
    );
  }
}

// المحتوى الفعلي المشترك (عنوان + Grid). إذا useDraggable==true نربط Grid بالـ scrollController
class AllProjectsContent extends StatelessWidget {
  final bool useDraggable;
  final ScrollController? externalController;

  const AllProjectsContent(
      {super.key, this.useDraggable = true, this.externalController});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // responsive و "أقصى 3 كروت في الصف"
    final crossCount = screenWidth >= 1000
        ? 3
        : screenWidth >= 700
            ? 3
            : screenWidth >= 600
                ? 2
                : 1;

    // تأكد أن crossCount لا يتجاوز 3
    final int effectiveCrossCount = crossCount.clamp(1, 3);

    final childAspectRatio = screenWidth > 1200
        ? 0.8
        : screenWidth > 900
            ? 0.85
            : screenWidth > 700
                ? 0.9
                : 0.95;

    final container = Container(
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey[900]
            : Colors.white,
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(screenWidth * 0.04)),
      ),
      child: Column(
        children: [
          SizedBox(height: screenHeight * 0.015),
          Container(
            width: screenWidth * 0.15,
            height: screenHeight * 0.008,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(screenWidth * 0.015),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(screenWidth * 0.03),
            child: Row(
              children: [
                Text(
                  l10n?.myProjectsTitle ?? 'All Projects',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth > 600 ? 24 : 20,
                      ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // الشبكة: نربط controller عندما نستخدم Draggable
          Expanded(
            child: GridView.builder(
              controller: useDraggable ? externalController : null,
              physics: useDraggable
                  ? const AlwaysScrollableScrollPhysics()
                  : const BouncingScrollPhysics(),
              shrinkWrap: !useDraggable,
              padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.03,
                  vertical: screenHeight * 0.02),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: effectiveCrossCount,
                childAspectRatio: childAspectRatio,
                crossAxisSpacing: screenWidth * 0.03,
                mainAxisSpacing: screenHeight * 0.03,
              ),
              itemCount: projects.length,
              itemBuilder: (context, index) {
                return ProjectCard(project: projects[index]);
              },
            ),
          ),
        ],
      ),
    );

    // عندما نعرض داخل Dialog على الويب، نريد زوايا مستديرة على كل الحواف
    if (!useDraggable) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: container,
      );
    }

    return container;
  }
}

// =========================
// Bottom sheet للتفاصيل مع Carousel
// - تفاصيل المشروع تظهر فقط في هذا الـ bottom sheet مع صور متجاوبة وزر الرابط إذا وُجد
// =========================
class ProjectDetailsSheet extends StatelessWidget {
  final Project project;

  const ProjectDetailsSheet({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Skeletonizer(
          enabled: MyApp.of(context)!.isSwitching,
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[900] : Colors.white,
              borderRadius: BorderRadius.vertical(
                  top: Radius.circular(screenWidth * 0.04)),
            ),
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                      vertical: screenHeight * 0.015,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            project.name,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: screenWidth > 600 ? 24 : 20,
                                ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                  if (project.imageAssets.isNotEmpty)
                    CarouselSlider(
                      options: CarouselOptions(
                        height: screenHeight * 0.5,
                        autoPlay: true,
                        enlargeCenterPage: true,
                        aspectRatio: 9 / 16,
                        viewportFraction: screenWidth > 800 ? 0.5 : 0.8,
                      ),
                      items: project.imageAssets.map((asset) {
                        return Builder(builder: (BuildContext context) {
                          return Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.015),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(screenWidth * 0.03),
                              color: Colors.grey[200],
                            ),
                            child: ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(screenWidth * 0.03),
                              child: Image.asset(
                                asset,
                                fit: BoxFit.contain,
                                width: double.infinity,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                  color: Colors.grey[100],
                                  child: const Center(
                                      child:
                                          Icon(Icons.broken_image, size: 40)),
                                ),
                              ),
                            ),
                          );
                        });
                      }).toList(),
                    )
                  else
                    Container(
                      height: screenHeight * 0.4,
                      color: Colors.grey[200],
                      child: const Center(
                        child: Icon(Icons.image_not_supported, size: 40),
                      ),
                    ),
                  SizedBox(height: screenHeight * 0.02),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                    child: Text(
                      project.getDetails(l10n),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: screenWidth > 600 ? 16 : 14,
                          ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.025),
                  if (project.link.isNotEmpty)
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          final uri = Uri.parse(project.link);
                          try {
                            if (await canLaunchUrl(uri)) {
                              await launchUrl(uri,
                                  mode: LaunchMode.externalApplication);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Cannot open link')));
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Error: $e')));
                          }
                        },
                        icon: const Icon(Icons.open_in_new),
                        label: Text(l10n?.viewProject ?? 'View Project'),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.07,
                            vertical: screenHeight * 0.018,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(screenWidth * 0.025),
                          ),
                        ),
                      ),
                    ),
                  SizedBox(height: screenHeight * 0.03),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
