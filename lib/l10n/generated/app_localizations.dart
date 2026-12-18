import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @locationRole.
  ///
  /// In en, this message translates to:
  /// **'—   HO CHI MINH CITY  •  MOBILE DEVELOPER'**
  String get locationRole;

  /// No description provided for @greeting.
  ///
  /// In en, this message translates to:
  /// **'Hey there! I’m'**
  String get greeting;

  /// No description provided for @shortName.
  ///
  /// In en, this message translates to:
  /// **'Việt Hưng.'**
  String get shortName;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'View my work'**
  String get explore;

  /// No description provided for @contactNow.
  ///
  /// In en, this message translates to:
  /// **'Get in touch'**
  String get contactNow;

  /// No description provided for @rolePrefix.
  ///
  /// In en, this message translates to:
  /// **'I’m a'**
  String get rolePrefix;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Lê Nguyễn Việt Hưng'**
  String get fullName;

  /// No description provided for @profileRole.
  ///
  /// In en, this message translates to:
  /// **'Senior Mobile / Flutter Developer'**
  String get profileRole;

  /// No description provided for @studioId.
  ///
  /// In en, this message translates to:
  /// **'ID • SGN-2026                         VN'**
  String get studioId;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'4+ years'**
  String get years;

  /// No description provided for @experienceLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile experience'**
  String get experienceLabel;

  /// No description provided for @apps.
  ///
  /// In en, this message translates to:
  /// **'12+ apps'**
  String get apps;

  /// No description provided for @published.
  ///
  /// In en, this message translates to:
  /// **'Published on app stores'**
  String get published;

  /// No description provided for @mainTech.
  ///
  /// In en, this message translates to:
  /// **'Core technologies'**
  String get mainTech;

  /// No description provided for @technologies.
  ///
  /// In en, this message translates to:
  /// **'Flutter · Dart · Swift · Kotlin'**
  String get technologies;

  /// No description provided for @workplace.
  ///
  /// In en, this message translates to:
  /// **'Workplace'**
  String get workplace;

  /// No description provided for @companies.
  ///
  /// In en, this message translates to:
  /// **'WAOHire & ex-FPT Software'**
  String get companies;

  /// No description provided for @nameField.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get nameField;

  /// No description provided for @emailField.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailField;

  /// No description provided for @messageField.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageField;

  /// No description provided for @contactLabel.
  ///
  /// In en, this message translates to:
  /// **'CONTACT'**
  String get contactLabel;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'Let’s build your next app together.'**
  String get contactTitle;

  /// No description provided for @contactBody.
  ///
  /// In en, this message translates to:
  /// **'I’m open to mobile product collaborations, Flutter architecture consulting and senior mobile developer roles.'**
  String get contactBody;

  /// No description provided for @directEmail.
  ///
  /// In en, this message translates to:
  /// **'Direct email'**
  String get directEmail;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Email address copied'**
  String get copied;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Ho Chi Minh City, Vietnam'**
  String get location;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredField;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get invalidEmail;

  /// No description provided for @compose.
  ///
  /// In en, this message translates to:
  /// **'Open email app ↗'**
  String get compose;

  /// No description provided for @reviewDraft.
  ///
  /// In en, this message translates to:
  /// **'Review and send the draft in your email app.'**
  String get reviewDraft;

  /// No description provided for @ready.
  ///
  /// In en, this message translates to:
  /// **'Ready to explore?'**
  String get ready;

  /// No description provided for @openDoor.
  ///
  /// In en, this message translates to:
  /// **'Open project →'**
  String get openDoor;

  /// No description provided for @enterDoor.
  ///
  /// In en, this message translates to:
  /// **'Click the door to enter →'**
  String get enterDoor;

  /// No description provided for @galleryLabel.
  ///
  /// In en, this message translates to:
  /// **'ONE APP BEHIND EACH DOOR'**
  String get galleryLabel;

  /// No description provided for @galleryTitle.
  ///
  /// In en, this message translates to:
  /// **'What’s behind each door?'**
  String get galleryTitle;

  /// No description provided for @hoverHint.
  ///
  /// In en, this message translates to:
  /// **'Hover over a door to preview the app. Click to explore the project.'**
  String get hoverHint;

  /// No description provided for @tapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a door to preview the app.'**
  String get tapHint;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get home;

  /// No description provided for @projectNav.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get projectNav;

  /// No description provided for @experienceNav.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experienceNav;

  /// No description provided for @contactNav.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contactNav;

  /// No description provided for @journey.
  ///
  /// In en, this message translates to:
  /// **'MY JOURNEY'**
  String get journey;

  /// No description provided for @workHistory.
  ///
  /// In en, this message translates to:
  /// **'Work experience'**
  String get workHistory;

  /// No description provided for @expertise.
  ///
  /// In en, this message translates to:
  /// **'EXPERTISE'**
  String get expertise;

  /// No description provided for @coreSkills.
  ///
  /// In en, this message translates to:
  /// **'Core skills'**
  String get coreSkills;

  /// No description provided for @availability.
  ///
  /// In en, this message translates to:
  /// **'Available for projects'**
  String get availability;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'☾  Studio Dark'**
  String get dark;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'☀  Daylight'**
  String get light;

  /// No description provided for @toggleTheme.
  ///
  /// In en, this message translates to:
  /// **'Toggle theme'**
  String get toggleTheme;

  /// No description provided for @navigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get navigation;

  /// No description provided for @copyright.
  ///
  /// In en, this message translates to:
  /// **'© 2026 Lê Nguyễn Việt Hưng'**
  String get copyright;

  /// No description provided for @backTop.
  ///
  /// In en, this message translates to:
  /// **'Back to top ↑'**
  String get backTop;

  /// No description provided for @backGallery.
  ///
  /// In en, this message translates to:
  /// **'←  Project gallery'**
  String get backGallery;

  /// No description provided for @switchProject.
  ///
  /// In en, this message translates to:
  /// **'Switch project'**
  String get switchProject;

  /// No description provided for @screenshots.
  ///
  /// In en, this message translates to:
  /// **'App screenshots'**
  String get screenshots;

  /// No description provided for @challenge.
  ///
  /// In en, this message translates to:
  /// **'The challenge'**
  String get challenge;

  /// No description provided for @solution.
  ///
  /// In en, this message translates to:
  /// **'The solution'**
  String get solution;

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get results;

  /// No description provided for @previousImage.
  ///
  /// In en, this message translates to:
  /// **'Previous image'**
  String get previousImage;

  /// No description provided for @nextImage.
  ///
  /// In en, this message translates to:
  /// **'Next image'**
  String get nextImage;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Lê Nguyễn Việt Hưng • Mobile Developer'**
  String get appTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Chuyển sang tiếng Việt'**
  String get language;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Message from {name}'**
  String subject(String name);

  /// No description provided for @fallback.
  ///
  /// In en, this message translates to:
  /// **'Please email {address} directly'**
  String fallback(String address);

  /// No description provided for @copyError.
  ///
  /// In en, this message translates to:
  /// **'Could not copy {address}'**
  String copyError(String address);

  /// No description provided for @copyEmail.
  ///
  /// In en, this message translates to:
  /// **'{address}   ·   Copy'**
  String copyEmail(String address);

  /// No description provided for @seniorFlutter.
  ///
  /// In en, this message translates to:
  /// **'Senior Flutter Developer'**
  String get seniorFlutter;

  /// No description provided for @mobileUi.
  ///
  /// In en, this message translates to:
  /// **'Mobile UI Engineer'**
  String get mobileUi;

  /// No description provided for @architect.
  ///
  /// In en, this message translates to:
  /// **'Cross-Platform Architect'**
  String get architect;

  /// No description provided for @leadFlutter.
  ///
  /// In en, this message translates to:
  /// **'Lead Flutter Developer'**
  String get leadFlutter;

  /// No description provided for @seniorMobile.
  ///
  /// In en, this message translates to:
  /// **'Senior Mobile Developer'**
  String get seniorMobile;

  /// No description provided for @mobileLead.
  ///
  /// In en, this message translates to:
  /// **'Mobile UI & Architecture Lead'**
  String get mobileLead;

  /// No description provided for @mobileDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Mobile Developer'**
  String get mobileDeveloper;

  /// No description provided for @crossSection.
  ///
  /// In en, this message translates to:
  /// **'01 / CROSS-PLATFORM'**
  String get crossSection;

  /// No description provided for @nativeSection.
  ///
  /// In en, this message translates to:
  /// **'02 / NATIVE BRIDGE'**
  String get nativeSection;

  /// No description provided for @motionSection.
  ///
  /// In en, this message translates to:
  /// **'03 / CRAFT & MOTION'**
  String get motionSection;

  /// No description provided for @productionSection.
  ///
  /// In en, this message translates to:
  /// **'04 / PRODUCTION'**
  String get productionSection;

  /// No description provided for @flutterSkill.
  ///
  /// In en, this message translates to:
  /// **'Cross-platform Flutter & Dart'**
  String get flutterSkill;

  /// No description provided for @nativeSkill.
  ///
  /// In en, this message translates to:
  /// **'Native iOS & Android integration'**
  String get nativeSkill;

  /// No description provided for @motionSkill.
  ///
  /// In en, this message translates to:
  /// **'Motion & micro-interactions'**
  String get motionSkill;

  /// No description provided for @releaseSkill.
  ///
  /// In en, this message translates to:
  /// **'App performance & release'**
  String get releaseSkill;

  /// No description provided for @crashFree.
  ///
  /// In en, this message translates to:
  /// **'Crash-free'**
  String get crashFree;

  /// No description provided for @checkIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get checkIn;

  /// No description provided for @finflowCategory.
  ///
  /// In en, this message translates to:
  /// **'Fintech & investing'**
  String get finflowCategory;

  /// No description provided for @finflowSummary.
  ///
  /// In en, this message translates to:
  /// **'Manage your finances and track your investment portfolio in real time.'**
  String get finflowSummary;

  /// No description provided for @finflowPerformance.
  ///
  /// In en, this message translates to:
  /// **'120 fps charts and instant transaction sync'**
  String get finflowPerformance;

  /// No description provided for @finflowRating.
  ///
  /// In en, this message translates to:
  /// **'4.9★ on the App Store • 85K+ downloads'**
  String get finflowRating;

  /// No description provided for @finflowPlatforms.
  ///
  /// In en, this message translates to:
  /// **'iOS & Android with native biometrics'**
  String get finflowPlatforms;

  /// No description provided for @finflowPeriod.
  ///
  /// In en, this message translates to:
  /// **'2025 – Present'**
  String get finflowPeriod;

  /// No description provided for @downloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloads;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @finflowProblem.
  ///
  /// In en, this message translates to:
  /// **'Investors needed a single view of assets across multiple accounts. Frequent WebSocket updates caused frame drops on mid-range phones.'**
  String get finflowProblem;

  /// No description provided for @finflowArchitecture.
  ///
  /// In en, this message translates to:
  /// **'Used Clean Architecture and Riverpod to separate financial logic from the interface.'**
  String get finflowArchitecture;

  /// No description provided for @finflowParsing.
  ///
  /// In en, this message translates to:
  /// **'Moved WebSocket JSON parsing to Dart isolates to keep UI work under 5 ms per frame.'**
  String get finflowParsing;

  /// No description provided for @finflowSecurity.
  ///
  /// In en, this message translates to:
  /// **'Connected native Face ID and Touch ID through MethodChannel and added local AES-256 encryption.'**
  String get finflowSecurity;

  /// No description provided for @finflowChart.
  ///
  /// In en, this message translates to:
  /// **'Sustained chart frame rate'**
  String get finflowChart;

  /// No description provided for @coldStart.
  ///
  /// In en, this message translates to:
  /// **'Cold start time'**
  String get coldStart;

  /// No description provided for @storeRating.
  ///
  /// In en, this message translates to:
  /// **'App Store rating'**
  String get storeRating;

  /// No description provided for @portfolioTitle.
  ///
  /// In en, this message translates to:
  /// **'Portfolio overview'**
  String get portfolioTitle;

  /// No description provided for @portfolioCaption.
  ///
  /// In en, this message translates to:
  /// **'CustomPainter charts show changes in asset values in real time.'**
  String get portfolioCaption;

  /// No description provided for @spendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Spending breakdown'**
  String get spendingTitle;

  /// No description provided for @spendingCaption.
  ///
  /// In en, this message translates to:
  /// **'An interactive donut chart groups monthly spending by category.'**
  String get spendingCaption;

  /// No description provided for @transfersTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart transfers'**
  String get transfersTitle;

  /// No description provided for @transfersCaption.
  ///
  /// In en, this message translates to:
  /// **'Choose a recent recipient and confirm with one tap.'**
  String get transfersCaption;

  /// No description provided for @biometricsTitle.
  ///
  /// In en, this message translates to:
  /// **'Biometric security'**
  String get biometricsTitle;

  /// No description provided for @biometricsCaption.
  ///
  /// In en, this message translates to:
  /// **'Native Face ID protects sensitive transactions.'**
  String get biometricsCaption;

  /// No description provided for @auramoveCategory.
  ///
  /// In en, this message translates to:
  /// **'Rides & delivery'**
  String get auramoveCategory;

  /// No description provided for @auramoveSummary.
  ///
  /// In en, this message translates to:
  /// **'Book rides and track deliveries in real time with precise location updates.'**
  String get auramoveSummary;

  /// No description provided for @auramovePerformance.
  ///
  /// In en, this message translates to:
  /// **'Smooth driver tracking with 30% lower battery use'**
  String get auramovePerformance;

  /// No description provided for @auramoveRating.
  ///
  /// In en, this message translates to:
  /// **'4.8★ on Google Play • 120K+ trips per month'**
  String get auramoveRating;

  /// No description provided for @auramovePlatforms.
  ///
  /// In en, this message translates to:
  /// **'iOS & Android with Live Activities on iOS'**
  String get auramovePlatforms;

  /// No description provided for @monthlyTrips.
  ///
  /// In en, this message translates to:
  /// **'Trips/month'**
  String get monthlyTrips;

  /// No description provided for @auramoveProblem.
  ///
  /// In en, this message translates to:
  /// **'Frequent GPS updates and route redraws caused phones to heat up and drained the battery on long trips.'**
  String get auramoveProblem;

  /// No description provided for @auramoveTracking.
  ///
  /// In en, this message translates to:
  /// **'Interpolated driver positions on the device and adjusted the frequency of gRPC updates.'**
  String get auramoveTracking;

  /// No description provided for @auramoveCaching.
  ///
  /// In en, this message translates to:
  /// **'Optimized map caching and isolated trip state in a dedicated BLoC.'**
  String get auramoveCaching;

  /// No description provided for @auramoveLive.
  ///
  /// In en, this message translates to:
  /// **'Added iOS Live Activities to show driver arrival times on the lock screen.'**
  String get auramoveLive;

  /// No description provided for @gpsBattery.
  ///
  /// In en, this message translates to:
  /// **'GPS battery use'**
  String get gpsBattery;

  /// No description provided for @tripCount.
  ///
  /// In en, this message translates to:
  /// **'Monthly trips'**
  String get tripCount;

  /// No description provided for @matchingTime.
  ///
  /// In en, this message translates to:
  /// **'Driver matching time'**
  String get matchingTime;

  /// No description provided for @mapTitle.
  ///
  /// In en, this message translates to:
  /// **'Live map'**
  String get mapTitle;

  /// No description provided for @mapCaption.
  ///
  /// In en, this message translates to:
  /// **'Follow the driver along the route with smooth location updates.'**
  String get mapCaption;

  /// No description provided for @vehicleTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a ride'**
  String get vehicleTitle;

  /// No description provided for @vehicleCaption.
  ///
  /// In en, this message translates to:
  /// **'Compare fares and estimated pickup times.'**
  String get vehicleCaption;

  /// No description provided for @chatTitle.
  ///
  /// In en, this message translates to:
  /// **'Driver chat'**
  String get chatTitle;

  /// No description provided for @chatCaption.
  ///
  /// In en, this message translates to:
  /// **'Message the driver directly or choose a quick reply.'**
  String get chatCaption;

  /// No description provided for @receiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip receipt'**
  String get receiptTitle;

  /// No description provided for @receiptCaption.
  ///
  /// In en, this message translates to:
  /// **'Review your route, check reward points and rate the trip.'**
  String get receiptCaption;

  /// No description provided for @lumafitCategory.
  ///
  /// In en, this message translates to:
  /// **'Health & fitness'**
  String get lumafitCategory;

  /// No description provided for @lumafitSummary.
  ///
  /// In en, this message translates to:
  /// **'Track health metrics and follow a personalized training plan with a connected watch.'**
  String get lumafitSummary;

  /// No description provided for @lumafitSync.
  ///
  /// In en, this message translates to:
  /// **'Sync heart rate and activity rings offline'**
  String get lumafitSync;

  /// No description provided for @lumafitRating.
  ///
  /// In en, this message translates to:
  /// **'4.9★ on the App Store • 60K+ users'**
  String get lumafitRating;

  /// No description provided for @lumafitPlatforms.
  ///
  /// In en, this message translates to:
  /// **'Offline support on iOS & Android'**
  String get lumafitPlatforms;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @lumafitProblem.
  ///
  /// In en, this message translates to:
  /// **'People often lose connectivity at the gym or on outdoor runs. They still need to record heart rate and sync accurately with Apple Health.'**
  String get lumafitProblem;

  /// No description provided for @lumafitStorage.
  ///
  /// In en, this message translates to:
  /// **'Stored data locally and synced it in the background when connectivity returned.'**
  String get lumafitStorage;

  /// No description provided for @lumafitIntegration.
  ///
  /// In en, this message translates to:
  /// **'Integrated Apple HealthKit and Android Health Connect.'**
  String get lumafitIntegration;

  /// No description provided for @lumafitMotion.
  ///
  /// In en, this message translates to:
  /// **'Animated activity rings and workout milestones with Rive.'**
  String get lumafitMotion;

  /// No description provided for @offlineSupport.
  ///
  /// In en, this message translates to:
  /// **'Offline availability'**
  String get offlineSupport;

  /// No description provided for @activeUsers.
  ///
  /// In en, this message translates to:
  /// **'Regular users'**
  String get activeUsers;

  /// No description provided for @stableSessions.
  ///
  /// In en, this message translates to:
  /// **'Crash-free sessions'**
  String get stableSessions;

  /// No description provided for @ringsTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity rings'**
  String get ringsTitle;

  /// No description provided for @ringsCaption.
  ///
  /// In en, this message translates to:
  /// **'See steps, calories burned and daily goals at a glance.'**
  String get ringsCaption;

  /// No description provided for @timerTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout timer'**
  String get timerTitle;

  /// No description provided for @timerCaption.
  ///
  /// In en, this message translates to:
  /// **'A large countdown keeps the remaining time easy to read during workouts.'**
  String get timerCaption;

  /// No description provided for @heartTitle.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get heartTitle;

  /// No description provided for @heartCaption.
  ///
  /// In en, this message translates to:
  /// **'View live heart rate data from Apple Watch or Wear OS.'**
  String get heartCaption;

  /// No description provided for @nutritionTitle.
  ///
  /// In en, this message translates to:
  /// **'Nutrition log'**
  String get nutritionTitle;

  /// No description provided for @nutritionCaption.
  ///
  /// In en, this message translates to:
  /// **'Track daily protein, carbohydrate and water intake.'**
  String get nutritionCaption;

  /// No description provided for @cinepassCategory.
  ///
  /// In en, this message translates to:
  /// **'Entertainment & events'**
  String get cinepassCategory;

  /// No description provided for @cinepassSummary.
  ///
  /// In en, this message translates to:
  /// **'Book cinema and concert tickets with dynamic QR codes.'**
  String get cinepassSummary;

  /// No description provided for @cinepassPerformance.
  ///
  /// In en, this message translates to:
  /// **'Interactive seat selection and 0.4-second check-in'**
  String get cinepassPerformance;

  /// No description provided for @cinepassRating.
  ///
  /// In en, this message translates to:
  /// **'4.9★ on the App Store • 150K+ tickets issued'**
  String get cinepassRating;

  /// No description provided for @cinepassPlatforms.
  ///
  /// In en, this message translates to:
  /// **'iOS & Android with Apple Wallet on iOS'**
  String get cinepassPlatforms;

  /// No description provided for @ticketCount.
  ///
  /// In en, this message translates to:
  /// **'Tickets issued'**
  String get ticketCount;

  /// No description provided for @cinepassProblem.
  ///
  /// In en, this message translates to:
  /// **'Congested mobile networks at packed stadiums and cinemas prevented guests from loading their QR tickets at the entrance.'**
  String get cinepassProblem;

  /// No description provided for @cinepassSigning.
  ///
  /// In en, this message translates to:
  /// **'Built digitally signed tickets that work entirely offline.'**
  String get cinepassSigning;

  /// No description provided for @cinepassSeating.
  ///
  /// In en, this message translates to:
  /// **'Used CustomPainter to keep zooming smooth at 60–120 fps on maps with thousands of seats.'**
  String get cinepassSeating;

  /// No description provided for @cinepassWallet.
  ///
  /// In en, this message translates to:
  /// **'Added direct support for Apple Wallet and Google Wallet.'**
  String get cinepassWallet;

  /// No description provided for @scanTime.
  ///
  /// In en, this message translates to:
  /// **'Ticket scan time'**
  String get scanTime;

  /// No description provided for @eventTickets.
  ///
  /// In en, this message translates to:
  /// **'Event tickets issued'**
  String get eventTickets;

  /// No description provided for @networkErrors.
  ///
  /// In en, this message translates to:
  /// **'Network-related check-in failures'**
  String get networkErrors;

  /// No description provided for @moviesTitle.
  ///
  /// In en, this message translates to:
  /// **'Now showing'**
  String get moviesTitle;

  /// No description provided for @moviesCaption.
  ///
  /// In en, this message translates to:
  /// **'Browse movie posters with smooth Hero transitions.'**
  String get moviesCaption;

  /// No description provided for @seatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Seat map'**
  String get seatsTitle;

  /// No description provided for @seatsCaption.
  ///
  /// In en, this message translates to:
  /// **'Zoom in and select a seat on the interactive map.'**
  String get seatsCaption;

  /// No description provided for @ticketTitle.
  ///
  /// In en, this message translates to:
  /// **'QR ticket'**
  String get ticketTitle;

  /// No description provided for @ticketCaption.
  ///
  /// In en, this message translates to:
  /// **'Offline QR tickets include an animated safeguard against screenshots.'**
  String get ticketCaption;

  /// No description provided for @concertTitle.
  ///
  /// In en, this message translates to:
  /// **'Concert calendar'**
  String get concertTitle;

  /// No description provided for @concertCaption.
  ///
  /// In en, this message translates to:
  /// **'Follow performance schedules and receive automatic reminders.'**
  String get concertCaption;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'I design and build iOS and Android apps that run at 60–120 fps. I pair clean architecture with subtle motion so every tap feels natural.'**
  String get bio;

  /// No description provided for @currentPeriod.
  ///
  /// In en, this message translates to:
  /// **'Sep 2025 – Present'**
  String get currentPeriod;

  /// No description provided for @currentWork.
  ///
  /// In en, this message translates to:
  /// **'Lead mobile architecture, optimize cross-platform performance with Impeller at 120 Hz and automate CI/CD.'**
  String get currentWork;

  /// No description provided for @previousPeriod.
  ///
  /// In en, this message translates to:
  /// **'2022 – Aug 2025'**
  String get previousPeriod;

  /// No description provided for @previousWork.
  ///
  /// In en, this message translates to:
  /// **'Built large-scale enterprise and consumer apps for clients in Japan and Singapore.'**
  String get previousWork;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get education;

  /// No description provided for @degree.
  ///
  /// In en, this message translates to:
  /// **'Software Engineering'**
  String get degree;

  /// No description provided for @university.
  ///
  /// In en, this message translates to:
  /// **'FPT University, Ho Chi Minh City'**
  String get university;

  /// No description provided for @studies.
  ///
  /// In en, this message translates to:
  /// **'Studied data structures, software architecture and mobile systems development.'**
  String get studies;

  /// No description provided for @crossPlatformDetails.
  ///
  /// In en, this message translates to:
  /// **'Share code across iOS and Android using Clean Architecture, Riverpod, BLoC and modular design.'**
  String get crossPlatformDetails;

  /// No description provided for @nativeDetails.
  ///
  /// In en, this message translates to:
  /// **'Connect Swift and Kotlin through MethodChannel for biometrics, maps, payments and background services.'**
  String get nativeDetails;

  /// No description provided for @motionDetails.
  ///
  /// In en, this message translates to:
  /// **'Use CustomPainter, spring animations, Rive and haptics to create precise touch feedback.'**
  String get motionDetails;

  /// No description provided for @releaseDetails.
  ///
  /// In en, this message translates to:
  /// **'Optimize rendering at 60–120 fps, reduce startup time, automate CI/CD with Fastlane and maintain a 99.7% crash-free rate.'**
  String get releaseDetails;

  /// No description provided for @finflowTech.
  ///
  /// In en, this message translates to:
  /// **'Tech stack: Flutter, Dart Isolates, Riverpod, WebSocket'**
  String get finflowTech;

  /// No description provided for @auramoveTech.
  ///
  /// In en, this message translates to:
  /// **'Tech stack: Flutter, BLoC, Google Maps SDK, gRPC'**
  String get auramoveTech;

  /// No description provided for @lumafitTech.
  ///
  /// In en, this message translates to:
  /// **'Tech stack: Flutter, HealthKit, Google Fit, Rive'**
  String get lumafitTech;

  /// No description provided for @cinepassTech.
  ///
  /// In en, this message translates to:
  /// **'Tech stack: Flutter, Hero Motion, Offline QR Crypto'**
  String get cinepassTech;

  /// No description provided for @aboutName.
  ///
  /// In en, this message translates to:
  /// **'Lê Nguyễn\nViệt Hưng'**
  String get aboutName;

  /// No description provided for @followMe.
  ///
  /// In en, this message translates to:
  /// **'Follow me'**
  String get followMe;

  /// No description provided for @yearUnit.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get yearUnit;

  /// No description provided for @appsUnit.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get appsUnit;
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
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
