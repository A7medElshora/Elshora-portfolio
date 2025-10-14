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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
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

  /// The title of the application.
  String get appTitle;

  /// The title for the 'About Me' section.
  String get aboutMeTitle;

  /// The content describing the developer in the 'About Me' section.
  String get aboutMeContent;

  /// The title for the 'My Projects' section.
  String get myProjectsTitle;

  /// The title for the 'Contact Me' section.
  String get contactTitle;

  /// The label for the CV download button.
  String get downloadCV;

  /// The label for the name input field.
  String get nameLabel;

  /// The label for the email input field.
  String get emailLabel;

  /// The label for the message input field.
  String get messageLabel;

  /// The label for the send message button.
  String get sendMessage;

  /// The success message when a message is sent.
  String get messageSent;

  /// The error message when a message fails to send.
  String get messageFailed;

  /// The label for the view project button.
  String get viewProject;

  /// Short description for the M3ahed.com project.
  String get m3ashedDescription;

  /// Short description for the El-Gahrib in Biology project.
  String get elGahribDescription;

  /// Short description for the CRM project.
  String get crmDescription;

  /// Short description for the Egy Health Trip project.
  String get egyHealthDescription;

  /// Short description for the Bio_Mahmoud_Eid project.
  String get bioMahmoudDescription;

  /// Short description for the Doctory Clinic project.
  String get doctoryClinicDescription;

  /// Short description for the Baby Hub project.
  String get babyHubDescription;

  /// Short description for the El Najar project.
  String get elNajarDescription;

  /// Short description for the Spectra project.
  String get spectraDescription;

  /// Short description for the Stranger Biology project.
  String get strangerBiologyDescription;

  /// Short description for the Shifa Call project.
  String get shifaCallDescription;

  /// Short description for the Doctors Shifa Call project.
  String get doctorsShifaCallDescription;

  /// Short description for the Graduation Project (Tilapia ML).
  String get graduationProjectDescription;

  /// Long description for the M3ahed.com project.
  String get m3ashedLongDescription;

  /// Long description for the El-Gahrib in Biology project.
  String get elGahribLongDescription;

  /// Long description for the Egy Health Trip project.
  String get egyHealthLongDescription;

  /// Long description for the Bio_Mahmoud_Eid project.
  String get bioMahmoudLongDescription;

  /// Long description for the CRM project.
  String get crmLongDescription;

  /// Long description for the Doctory Clinic project.
  String get doctoryClinicLongDescription;

  /// Long description for the Baby Hub project.
  String get babyHubLongDescription;

  /// Long description for the El Najar project.
  String get elNajarLongDescription;

  /// Long description for the Spectra project.
  String get spectraLongDescription;

  /// Long description for the Stranger Biology project.
  String get strangerBiologyLongDescription;

  /// Long description for the Shifa Call project.
  String get shifaCallLongDescription;

  /// Long description for the Doctors Shifa Call project.
  String get doctorsShifaCallLongDescription;

  /// Long description for the Graduation Project (Tilapia ML).
  String get graduationProjectLongDescription;

  /// Details for the M3ahed.com project (technologies and features).
  String get m3ashedDetails;

  /// Details for the El-Gahrib in Biology project (technologies and features).
  String get elGahribDetails;

  /// Details for the CRM project (technologies and features).
  String get crmDetails;

  /// Details for the Egy Health Trip project (technologies and features).
  String get egyHealthDetails;

  /// Details for the Doctory Clinic project (technologies and features).
  String get doctoryClinicDetails;

  /// Details for the Baby Hub project (technologies and features).
  String get babyHubDetails;

  /// Details for the El Najar project (technologies and features).
  String get elNajarDetails;

  /// Details for the Spectra project (technologies and features).
  String get spectraDetails;

  /// Details for the Stranger Biology project (technologies and features).
  String get strangerBiologyDetails;

  /// Details for the Shifa Call project (technologies and features).
  String get shifaCallDetails;

  /// Details for the Doctors Shifa Call project (technologies and features).
  String get doctorsShifaCallDetails;

  /// Details for the Graduation Project (Tilapia ML) (technologies and features).
  String get graduationProjectDetails;

  /// The label for the project details section.
  String get projectDetails;

  /// The label for light mode theme.
  String get lightMode;

  /// The label for dark mode theme.
  String get darkMode;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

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