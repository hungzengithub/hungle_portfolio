import '../l10n/generated/app_localizations.dart';

const email = 'viethung.dev@gmail.com';
List<String> roles(AppLocalizations l) => [
  l.seniorFlutter,
  l.mobileUi,
  l.architect,
];
typedef Metric = ({String label, String value});
typedef Screen = ({String title, String caption, int image});
typedef Project = ({
  String id,
  String name,
  String category,
  String doorColor,
  String shortDesc,
  List<String> bullets,
  String role,
  String timeline,
  List<String> platforms,
  List<Metric> stats,
  String problem,
  List<String> solution,
  List<String> techStack,
  List<Metric> results,
  List<Screen> screens,
});

final _projectCache = Expando<List<Project>>();
List<Project> projects(AppLocalizations l) =>
    _projectCache[l] ??= _buildProjects(l);
List<Project> _buildProjects(AppLocalizations l) => <Project>[
  (
    id: "finflow",
    name: "FinFlow",
    category: l.finflowCategory,
    doorColor: "#26466D",
    shortDesc: l.finflowSummary,
    bullets: [
      l.finflowTech,
      l.finflowPerformance,
      l.finflowRating,
      l.finflowPlatforms,
    ],
    role: l.leadFlutter,
    timeline: l.finflowPeriod,
    platforms: ["iOS", "Android"],
    stats: [
      (label: l.downloads, value: "85K+"),
      (label: l.rating, value: "4.9 ★"),
      (label: l.crashFree, value: "99.8%"),
    ],
    problem: l.finflowProblem,
    solution: [l.finflowArchitecture, l.finflowParsing, l.finflowSecurity],
    techStack: [
      "Flutter",
      "Dart Isolates",
      "Riverpod",
      "WebSocket",
      "CustomPainter",
      "Swift/Kotlin Biometrics",
    ],
    results: [
      (value: "120 FPS", label: l.finflowChart),
      (value: "-38%", label: l.coldStart),
      (value: "4.9 ★", label: l.storeRating),
    ],
    screens: [
      (title: l.portfolioTitle, caption: l.portfolioCaption, image: 0),
      (title: l.spendingTitle, caption: l.spendingCaption, image: 1),
      (title: l.transfersTitle, caption: l.transfersCaption, image: 2),
      (title: l.biometricsTitle, caption: l.biometricsCaption, image: 3),
    ],
  ),
  (
    id: "auramove",
    name: "AuraMove",
    category: l.auramoveCategory,
    doorColor: "#C45531",
    shortDesc: l.auramoveSummary,
    bullets: [
      l.auramoveTech,
      l.auramovePerformance,
      l.auramoveRating,
      l.auramovePlatforms,
    ],
    role: l.seniorMobile,
    timeline: "2024 – 2025",
    platforms: ["iOS", "Android"],
    stats: [
      (label: l.monthlyTrips, value: "120K+"),
      (label: l.rating, value: "4.8 ★"),
      (label: l.crashFree, value: "99.6%"),
    ],
    problem: l.auramoveProblem,
    solution: [l.auramoveTracking, l.auramoveCaching, l.auramoveLive],
    techStack: [
      "Flutter",
      "BLoC",
      "gRPC",
      "Google Maps SDK",
      "iOS Live Activities",
      "Firebase",
    ],
    results: [
      (value: "-30%", label: l.gpsBattery),
      (value: "120K+", label: l.tripCount),
      (value: "< 1.2s", label: l.matchingTime),
    ],
    screens: [
      (title: l.mapTitle, caption: l.mapCaption, image: 4),
      (title: l.vehicleTitle, caption: l.vehicleCaption, image: 5),
      (title: l.chatTitle, caption: l.chatCaption, image: 6),
      (title: l.receiptTitle, caption: l.receiptCaption, image: 7),
    ],
  ),
  (
    id: "lumafit",
    name: "LumaFit",
    category: l.lumafitCategory,
    doorColor: "#3C6654",
    shortDesc: l.lumafitSummary,
    bullets: [
      l.lumafitTech,
      l.lumafitSync,
      l.lumafitRating,
      l.lumafitPlatforms,
    ],
    role: l.mobileLead,
    timeline: "2024",
    platforms: ["iOS", "Android"],
    stats: [
      (label: l.users, value: "60K+"),
      (label: l.rating, value: "4.9 ★"),
      (label: l.crashFree, value: "99.9%"),
    ],
    problem: l.lumafitProblem,
    solution: [l.lumafitStorage, l.lumafitIntegration, l.lumafitMotion],
    techStack: [
      "Flutter",
      "Apple HealthKit",
      "Health Connect",
      "Rive",
      "Drift SQLite",
      "Riverpod",
    ],
    results: [
      (value: "100%", label: l.offlineSupport),
      (value: "60K+", label: l.activeUsers),
      (value: "99.9%", label: l.stableSessions),
    ],
    screens: [
      (title: l.ringsTitle, caption: l.ringsCaption, image: 8),
      (title: l.timerTitle, caption: l.timerCaption, image: 9),
      (title: l.heartTitle, caption: l.heartCaption, image: 10),
      (title: l.nutritionTitle, caption: l.nutritionCaption, image: 11),
    ],
  ),
  (
    id: "cinepass",
    name: "CinePass",
    category: l.cinepassCategory,
    doorColor: "#5D374B",
    shortDesc: l.cinepassSummary,
    bullets: [
      l.cinepassTech,
      l.cinepassPerformance,
      l.cinepassRating,
      l.cinepassPlatforms,
    ],
    role: l.seniorFlutter,
    timeline: "2025",
    platforms: ["iOS", "Android"],
    stats: [
      (label: l.ticketCount, value: "150K+"),
      (label: l.rating, value: "4.9 ★"),
      (label: l.checkIn, value: "0.4s"),
    ],
    problem: l.cinepassProblem,
    solution: [l.cinepassSigning, l.cinepassSeating, l.cinepassWallet],
    techStack: [
      "Flutter",
      "CustomPainter",
      "Offline Crypto QR",
      "Apple Wallet",
      "Hero Animations",
    ],
    results: [
      (value: "0.4s", label: l.scanTime),
      (value: "150K+", label: l.eventTickets),
      (value: "0%", label: l.networkErrors),
    ],
    screens: [
      (title: l.moviesTitle, caption: l.moviesCaption, image: 12),
      (title: l.seatsTitle, caption: l.seatsCaption, image: 13),
      (title: l.ticketTitle, caption: l.ticketCaption, image: 14),
      (title: l.concertTitle, caption: l.concertCaption, image: 15),
    ],
  ),
];

List<(String, String, String, String)> jobs(AppLocalizations l) => [
  (l.currentPeriod, l.seniorFlutter, "WAOHire", l.currentWork),
  (l.previousPeriod, l.mobileDeveloper, "FPT Software", l.previousWork),
  (l.education, l.degree, l.university, l.studies),
];
List<(String, String, String)> skills(AppLocalizations l) => [
  (l.crossSection, l.flutterSkill, l.crossPlatformDetails),
  (l.nativeSection, l.nativeSkill, l.nativeDetails),
  (l.motionSection, l.motionSkill, l.motionDetails),
  (l.productionSection, l.releaseSkill, l.releaseDetails),
];

const socials = [
  ('GitHub', 'https://github.com'),
  ('LinkedIn', 'https://linkedin.com'),
];

const aboutSkills = ['Flutter', 'Dart', 'Swift', 'Kotlin', 'Riverpod', 'BLoC'];
const yearsExperience = '4+';
const releasedApps = '12+';
