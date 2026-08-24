import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Ahmed ElSHORA Portfolio'**
  String get appTitle;

  /// No description provided for @aboutMeTitle.
  ///
  /// In en, this message translates to:
  /// **'About Me'**
  String get aboutMeTitle;

  /// No description provided for @aboutMeContent.
  ///
  /// In en, this message translates to:
  /// **'I am Ahmed ElSHORA, a passionate Flutter Developer based in Cairo, Egypt. Currently working at Tabibsoft Inc. since December 2024, I specialize in creating mobile and web applications using Flutter and Dart. With a B.S. in Information Technology from the Egyptian e-Learning University (2019-2023), I have developed a strong foundation in app development, including real-time chatting with WebSocket/SignalR, push notifications with Firebase (FCM), and deploying apps to the Google Play Store. My goal is to build intuitive and impactful solutions that enhance user experiences.'**
  String get aboutMeContent;

  /// No description provided for @myProjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Projects'**
  String get myProjectsTitle;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact me'**
  String get contactTitle;

  /// No description provided for @downloadCV.
  ///
  /// In en, this message translates to:
  /// **'Download CV'**
  String get downloadCV;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @messageLabel.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageLabel;

  /// No description provided for @sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get sendMessage;

  /// No description provided for @messageSent.
  ///
  /// In en, this message translates to:
  /// **'Message sent successfully!'**
  String get messageSent;

  /// No description provided for @messageFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send message.'**
  String get messageFailed;

  /// No description provided for @viewProject.
  ///
  /// In en, this message translates to:
  /// **'View Project'**
  String get viewProject;

  /// No description provided for @m3ashedDescription.
  ///
  /// In en, this message translates to:
  /// **'An educational app providing accessible learning resources in Arabic.'**
  String get m3ashedDescription;

  /// No description provided for @elGahribDescription.
  ///
  /// In en, this message translates to:
  /// **'App for biology education with videos, documents, and chat features.'**
  String get elGahribDescription;

  /// No description provided for @bioMahmoudDescription.
  ///
  /// In en, this message translates to:
  /// **'Medical tourism application with locations, bookings, and specialties.'**
  String get bioMahmoudDescription;

  /// No description provided for @crmDescription.
  ///
  /// In en, this message translates to:
  /// **'Internal app for TabibSoft to manage tasks and operations.'**
  String get crmDescription;

  /// No description provided for @egyHealthDescription.
  ///
  /// In en, this message translates to:
  /// **'A medical tourism app enhancing healthcare accessibility.'**
  String get egyHealthDescription;

  /// No description provided for @doctoryClinicDescription.
  ///
  /// In en, this message translates to:
  /// **'Custom app for clinics and hospitals (e.g., Dr. Uhud Abdel Azim – Pediatrics).'**
  String get doctoryClinicDescription;

  /// No description provided for @babyHubDescription.
  ///
  /// In en, this message translates to:
  /// **'Newborn awareness app with chat, notifications, and social login.'**
  String get babyHubDescription;

  /// No description provided for @elNajarDescription.
  ///
  /// In en, this message translates to:
  /// **'App for Bin Al-Najjar sales reps with PDF printing, cabinet management, and more.'**
  String get elNajarDescription;

  /// No description provided for @spectraDescription.
  ///
  /// In en, this message translates to:
  /// **'App for Dr. Ehab Al-Imam Hospital with integrated chat and notifications.'**
  String get spectraDescription;

  /// No description provided for @strangerBiologyDescription.
  ///
  /// In en, this message translates to:
  /// **'Online education app for biology and chemistry (live video, exams, etc.).'**
  String get strangerBiologyDescription;

  /// No description provided for @shifaCallDescription.
  ///
  /// In en, this message translates to:
  /// **'For Dr. Ahmed Dabour Hospitals – supports online consultation, booking, and payments.'**
  String get shifaCallDescription;

  /// No description provided for @doctorsShifaCallDescription.
  ///
  /// In en, this message translates to:
  /// **'Companion app for doctors to manage appointments and schedules.'**
  String get doctorsShifaCallDescription;

  /// No description provided for @graduationProjectDescription.
  ///
  /// In en, this message translates to:
  /// **'Graduation Project (2022): A mobile application using Flutter and machine learning to detect and diagnose diseased tilapia fish using the phone\'s camera or previously captured images.'**
  String get graduationProjectDescription;

  /// No description provided for @m3ashedLongDescription.
  ///
  /// In en, this message translates to:
  /// **'M3ahed.com: An Educational App developed and published on Google Play (2019-2023).\nThis program provides accessible learning resources, covering diverse subjects to support users’ educational needs. Its Arabic content aims to make quality education more available to Arabic-speaking learners, enhancing their learning experience through a language they are comfortable with.'**
  String get m3ashedLongDescription;

  /// No description provided for @elGahribLongDescription.
  ///
  /// In en, this message translates to:
  /// **'El-Gahrib_in_Biology: App For Mr. Adel El-Gharib so his students can view videos and documents in Biology, chat with the teacher, comment on videos/documents, do exams and receive notifications.'**
  String get elGahribLongDescription;

  /// No description provided for @egyHealthLongDescription.
  ///
  /// In en, this message translates to:
  /// **'Egy-Health-Trip: An application for medical tourism in Egypt with many features such as tourist places, locations of treatment centers, booking examinations, advertisements, notifications, and various medical specialties.'**
  String get egyHealthLongDescription;

  /// No description provided for @bioMahmoudLongDescription.
  ///
  /// In en, this message translates to:
  /// **'Bio_Mahmoud_Eid: App for medical services/medical tourism with places, centers, booking examinations, notifications, and specialties.'**
  String get bioMahmoudLongDescription;

  /// No description provided for @crmLongDescription.
  ///
  /// In en, this message translates to:
  /// **'CRM: TabibSoft\'s organizational application for engineers, management, and everyone working in the company to know the required tasks and other things.'**
  String get crmLongDescription;

  /// No description provided for @doctoryClinicLongDescription.
  ///
  /// In en, this message translates to:
  /// **'Doctory Clinic: Custom app for clinics and hospitals (e.g., Dr. Uhud Abdel Azim – Pediatrics). Supports patient management, appointments, and medical services. Published with 1+ downloads, rated for Everyone.'**
  String get doctoryClinicLongDescription;

  /// No description provided for @babyHubLongDescription.
  ///
  /// In en, this message translates to:
  /// **'Baby Hub: Newborn awareness app with chat, notifications, and social login. Provides educational content for new parents.'**
  String get babyHubLongDescription;

  /// No description provided for @elNajarLongDescription.
  ///
  /// In en, this message translates to:
  /// **'El Najar: App for Bin Al-Najjar sales reps with PDF printing, cabinet management, inventory tracking, and more features for field operations.'**
  String get elNajarLongDescription;

  /// No description provided for @spectraLongDescription.
  ///
  /// In en, this message translates to:
  /// **'Spectra: App for Dr. Ehab Al-Imam Hospital with integrated chat, notifications, patient records, and appointment scheduling.'**
  String get spectraLongDescription;

  /// No description provided for @strangerBiologyLongDescription.
  ///
  /// In en, this message translates to:
  /// **'Stranger Biology: Online education app for biology and chemistry with live videos, exams, interactive quizzes, and educational content.'**
  String get strangerBiologyLongDescription;

  /// No description provided for @shifaCallLongDescription.
  ///
  /// In en, this message translates to:
  /// **'Shifa Call: For Dr. Ahmed Dabour Hospitals – supports online consultation, booking, payments, video calls, and patient-doctor communication. Published with 5+ downloads, rated for 3+.'**
  String get shifaCallLongDescription;

  /// No description provided for @doctorsShifaCallLongDescription.
  ///
  /// In en, this message translates to:
  /// **'Doctors Shifa Call: Companion app for doctors to manage appointments, schedules, patient interactions, and hospital workflows.'**
  String get doctorsShifaCallLongDescription;

  /// No description provided for @graduationProjectLongDescription.
  ///
  /// In en, this message translates to:
  /// **'Graduation Project (2022): A mobile application using Flutter and machine learning to detect and diagnose diseased tilapia fish using the phone\'s camera or previously captured images. Includes image processing and AI model integration.'**
  String get graduationProjectLongDescription;

  /// No description provided for @m3ashedDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, Firebase\nFeatures: User authentication, real-time database, interactive lessons'**
  String get m3ashedDetails;

  /// No description provided for @elGahribDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, SQLite\nFeatures: Offline support, interactive quizzes, video tutorials'**
  String get elGahribDetails;

  /// No description provided for @crmDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, REST API\nFeatures: Customer management, analytics dashboard, task tracking'**
  String get crmDetails;

  /// No description provided for @egyHealthDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, Cloud Firestore\nFeatures: Appointment booking, health tracking, multilingual support'**
  String get egyHealthDetails;

  /// No description provided for @doctoryClinicDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, Firebase\nFeatures: Patient management, appointment booking, notifications'**
  String get doctoryClinicDetails;

  /// No description provided for @babyHubDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, Firebase\nFeatures: Social login, notifications, interactive chat'**
  String get babyHubDetails;

  /// No description provided for @elNajarDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, SQLite\nFeatures: PDF printing, inventory management, sales tracking'**
  String get elNajarDetails;

  /// No description provided for @spectraDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, Firebase\nFeatures: Integrated chat, notifications, appointment scheduling'**
  String get spectraDetails;

  /// No description provided for @strangerBiologyDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, WebSocket\nFeatures: Live videos, interactive quizzes, educational content'**
  String get strangerBiologyDetails;

  /// No description provided for @shifaCallDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, Firebase\nFeatures: Online consultations, booking, payments'**
  String get shifaCallDetails;

  /// No description provided for @doctorsShifaCallDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, REST API\nFeatures: Appointment management, schedule tracking, patient interaction'**
  String get doctorsShifaCallDetails;

  /// No description provided for @graduationProjectDetails.
  ///
  /// In en, this message translates to:
  /// **'Technologies: Flutter, TensorFlow Lite\nFeatures: Image processing, AI-based diagnosis'**
  String get graduationProjectDetails;

  /// No description provided for @projectDetails.
  ///
  /// In en, this message translates to:
  /// **'Project Details'**
  String get projectDetails;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @portfolioVisits.
  ///
  /// In en, this message translates to:
  /// **'Portfolio visits'**
  String get portfolioVisits;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
