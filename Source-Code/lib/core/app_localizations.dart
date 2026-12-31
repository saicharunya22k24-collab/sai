import 'package:material_ui/material_ui.dart';

import '../providers/locale_controller.dart';

/// Metadata for a language supported by RainWater Calculator.
class AppLanguage {
  const AppLanguage({
    required this.code,
    required this.nativeName,
    required this.englishName,
    required this.badge,
    required this.accent,
  });

  final String code;
  final String nativeName;
  final String englishName;
  final String badge;
  final Color accent;

  Locale get locale => Locale(code);
}

/// Type-safe localized strings with English fallback.
class AppLocalizations {
  const AppLocalizations(this.languageCode);

  final String languageCode;

  static const String defaultLanguageCode = 'en';

  static const List<AppLanguage> supportedLanguages = [
    AppLanguage(
      code: 'en',
      nativeName: 'English',
      englishName: 'English',
      badge: 'EN',
      accent: Color(0xFF0E7C86),
    ),
    AppLanguage(
      code: 'ta',
      nativeName: 'தமிழ்',
      englishName: 'Tamil',
      badge: 'TA',
      accent: Color(0xFF1B6CA8),
    ),
    AppLanguage(
      code: 'hi',
      nativeName: 'हिन्दी',
      englishName: 'Hindi',
      badge: 'HI',
      accent: Color(0xFF1E8465),
    ),
    AppLanguage(
      code: 'te',
      nativeName: 'తెలుగు',
      englishName: 'Telugu',
      badge: 'TE',
      accent: Color(0xFF2B6CB0),
    ),
    AppLanguage(
      code: 'ml',
      nativeName: 'മലയാളം',
      englishName: 'Malayalam',
      badge: 'ML',
      accent: Color(0xFF0F766E),
    ),
    AppLanguage(
      code: 'kn',
      nativeName: 'ಕನ್ನಡ',
      englishName: 'Kannada',
      badge: 'KN',
      accent: Color(0xFF0D9488),
    ),
    AppLanguage(
      code: 'es',
      nativeName: 'Español',
      englishName: 'Spanish',
      badge: 'ES',
      accent: Color(0xFF2563EB),
    ),
  ];

  static AppLanguage languageForCode(String code) {
    for (final lang in supportedLanguages) {
      if (lang.code == code) return lang;
    }
    return supportedLanguages.first;
  }

  static bool isSupported(String? code) {
    if (code == null) return false;
    return supportedLanguages.any((lang) => lang.code == code);
  }

  static String normalizeCode(String? code) {
    if (isSupported(code)) return code!;
    return defaultLanguageCode;
  }

  static AppLocalizations of(BuildContext context) {
    final scopedCode = LocaleScope.maybeOf(context)?.languageCode;
    final code = scopedCode ?? Localizations.maybeLocaleOf(context)?.languageCode;
    return AppLocalizations(normalizeCode(code));
  }

  _LocalizedStrings get _s => _translations[languageCode] ?? _enStrings;

  AppLanguage get currentLanguage => languageForCode(normalizeCode(languageCode));

  // App & navigation
  String get appTitle => _s.appTitle;
  String get appName => _s.appName;
  String get navHome => _s.navHome;
  String get navCalculate => _s.navCalculate;
  String get navHistory => _s.navHistory;
  String get navGuide => _s.navGuide;

  // Onboarding
  String get skip => _s.skip;
  String get next => _s.next;
  String get getStarted => _s.getStarted;
  String get slide1Badge => _s.slide1Badge;
  String get slide1Title => _s.slide1Title;
  String get slide1Description => _s.slide1Description;
  String get slide1Highlight1 => _s.slide1Highlight1;
  String get slide1Highlight2 => _s.slide1Highlight2;
  String get slide2Badge => _s.slide2Badge;
  String get slide2Title => _s.slide2Title;
  String get slide2Description => _s.slide2Description;
  String get slide2Highlight1 => _s.slide2Highlight1;
  String get slide2Highlight2 => _s.slide2Highlight2;
  String get slide3Badge => _s.slide3Badge;
  String get slide3Title => _s.slide3Title;
  String get slide3Description => _s.slide3Description;
  String get slide3Highlight1 => _s.slide3Highlight1;
  String get slide3Highlight2 => _s.slide3Highlight2;
  String slideSemanticLabel(int current, int total) =>
      _s.slideLabelTemplate.replaceAll('{current}', '$current').replaceAll('{total}', '$total');

  // Dashboard
  String get collectionPlanner => _s.collectionPlanner;
  String get readyToPlan => _s.readyToPlan;
  String get estimatePotential => _s.estimatePotential;
  String get startCalculation => _s.startCalculation;

  // Other screens
  String get calculatorTitle => _s.calculatorTitle;
  String get calculatorBody => _s.calculatorBody;
  String get historyTitle => _s.historyTitle;
  String get historyEmpty => _s.historyEmpty;
  String get guideTitle => _s.guideTitle;
  String get guideBody => _s.guideBody;

  // Language picker
  String get languageLabel => _s.languageLabel;
  String get chooseLanguage => _s.chooseLanguage;
  String get chooseLanguageSubtitle => _s.chooseLanguageSubtitle;
  String get searchLanguageHint => _s.searchLanguageHint;
  String get noLanguagesFound => _s.noLanguagesFound;
  String get languageUpdatedPrefix => _s.languageUpdatedPrefix;

  // Premium subscription
  String get premiumTitle => _s.premiumTitle;
  String get premiumBannerTitle => _s.premiumBannerTitle;
  String get premiumBannerSubtitle => _s.premiumBannerSubtitle;
  String get premiumActiveBadge => _s.premiumActiveBadge;
  String get premiumHeroTitle => _s.premiumHeroTitle;
  String get premiumHeroSubtitle => _s.premiumHeroSubtitle;
  String get monthlyPlan => _s.monthlyPlan;
  String get yearlyPlan => _s.yearlyPlan;
  String get perMonth => _s.perMonth;
  String get perYear => _s.perYear;
  String get billedMonthly => _s.billedMonthly;
  String get billedYearly => _s.billedYearly;
  String get bestValueSave => _s.bestValueSave;
  String get includedTitle => _s.includedTitle;
  String get featureUnlimited => _s.featureUnlimited;
  String get featureExport => _s.featureExport;
  String get featureAnalytics => _s.featureAnalytics;
  String get featureMultiRoof => _s.featureMultiRoof;
  String get featureAdFree => _s.featureAdFree;
  String get subscribeNow => _s.subscribeNow;
  String get currentPlan => _s.currentPlan;
  String get restorePurchase => _s.restorePurchase;
  String get purchaseRestored => _s.purchaseRestored;
  String get noActivePurchaseFound => _s.noActivePurchaseFound;
  String get cancelSubscription => _s.cancelSubscription;
  String get cancelConfirmTitle => _s.cancelConfirmTitle;
  String get cancelConfirmBody => _s.cancelConfirmBody;
  String get keepPlan => _s.keepPlan;
  String get confirmCancel => _s.confirmCancel;
  String get subscriptionCanceled => _s.subscriptionCanceled;
  String get checkoutTitle => _s.checkoutTitle;
  String get paymentMethodLabel => _s.paymentMethodLabel;
  String get demoCheckoutNote => _s.demoCheckoutNote;
  String get confirmPurchase => _s.confirmPurchase;
  String get purchaseSuccessTitle => _s.purchaseSuccessTitle;
  String get purchaseSuccessBody => _s.purchaseSuccessBody;
  String get transactionIdLabel => _s.transactionIdLabel;
  String get validUntilLabel => _s.validUntilLabel;
  String get done => _s.done;
  String get planActiveMessage => _s.planActiveMessage;

  // Welcome screen & profile
  String get greetingMorning => _s.greetingMorning;
  String get greetingAfternoon => _s.greetingAfternoon;
  String get greetingEvening => _s.greetingEvening;
  String get greetingNight => _s.greetingNight;
  String get welcomeSubtitle => _s.welcomeSubtitle;
  String get welcomeContinue => _s.welcomeContinue;
  String get editProfile => _s.editProfile;
  String get editProfileSubtitle => _s.editProfileSubtitle;
  String get yourNameLabel => _s.yourNameLabel;
  String get yourNameHint => _s.yourNameHint;
  String get chooseAvatarLabel => _s.chooseAvatarLabel;
  String get saveProfile => _s.saveProfile;
  String get statOffline => _s.statOffline;
  String get statSizing => _s.statSizing;
  String get statLanguages => _s.statLanguages;

  String greetingForHour(int hour) {
    if (hour >= 5 && hour < 12) return greetingMorning;
    if (hour >= 12 && hour < 17) return greetingAfternoon;
    if (hour >= 17 && hour < 21) return greetingEvening;
    return greetingNight;
  }
}

class _LocalizedStrings {
  const _LocalizedStrings({
    required this.appTitle,
    required this.appName,
    required this.navHome,
    required this.navCalculate,
    required this.navHistory,
    required this.navGuide,
    required this.skip,
    required this.next,
    required this.getStarted,
    required this.slide1Badge,
    required this.slide1Title,
    required this.slide1Description,
    required this.slide1Highlight1,
    required this.slide1Highlight2,
    required this.slide2Badge,
    required this.slide2Title,
    required this.slide2Description,
    required this.slide2Highlight1,
    required this.slide2Highlight2,
    required this.slide3Badge,
    required this.slide3Title,
    required this.slide3Description,
    required this.slide3Highlight1,
    required this.slide3Highlight2,
    required this.slideLabelTemplate,
    required this.collectionPlanner,
    required this.readyToPlan,
    required this.estimatePotential,
    required this.startCalculation,
    required this.calculatorTitle,
    required this.calculatorBody,
    required this.historyTitle,
    required this.historyEmpty,
    required this.guideTitle,
    required this.guideBody,
    required this.languageLabel,
    required this.chooseLanguage,
    required this.chooseLanguageSubtitle,
    required this.searchLanguageHint,
    required this.noLanguagesFound,
    required this.languageUpdatedPrefix,
    required this.premiumTitle,
    required this.premiumBannerTitle,
    required this.premiumBannerSubtitle,
    required this.premiumActiveBadge,
    required this.premiumHeroTitle,
    required this.premiumHeroSubtitle,
    required this.monthlyPlan,
    required this.yearlyPlan,
    required this.perMonth,
    required this.perYear,
    required this.billedMonthly,
    required this.billedYearly,
    required this.bestValueSave,
    required this.includedTitle,
    required this.featureUnlimited,
    required this.featureExport,
    required this.featureAnalytics,
    required this.featureMultiRoof,
    required this.featureAdFree,
    required this.subscribeNow,
    required this.currentPlan,
    required this.restorePurchase,
    required this.purchaseRestored,
    required this.noActivePurchaseFound,
    required this.cancelSubscription,
    required this.cancelConfirmTitle,
    required this.cancelConfirmBody,
    required this.keepPlan,
    required this.confirmCancel,
    required this.subscriptionCanceled,
    required this.checkoutTitle,
    required this.paymentMethodLabel,
    required this.demoCheckoutNote,
    required this.confirmPurchase,
    required this.purchaseSuccessTitle,
    required this.purchaseSuccessBody,
    required this.transactionIdLabel,
    required this.validUntilLabel,
    required this.done,
    required this.planActiveMessage,
    required this.greetingMorning,
    required this.greetingAfternoon,
    required this.greetingEvening,
    required this.greetingNight,
    required this.welcomeSubtitle,
    required this.welcomeContinue,
    required this.editProfile,
    required this.editProfileSubtitle,
    required this.yourNameLabel,
    required this.yourNameHint,
    required this.chooseAvatarLabel,
    required this.saveProfile,
    required this.statOffline,
    required this.statSizing,
    required this.statLanguages,
  });

  final String appTitle;
  final String appName;
  final String navHome;
  final String navCalculate;
  final String navHistory;
  final String navGuide;

  final String skip;
  final String next;
  final String getStarted;
  final String slide1Badge;
  final String slide1Title;
  final String slide1Description;
  final String slide1Highlight1;
  final String slide1Highlight2;
  final String slide2Badge;
  final String slide2Title;
  final String slide2Description;
  final String slide2Highlight1;
  final String slide2Highlight2;
  final String slide3Badge;
  final String slide3Title;
  final String slide3Description;
  final String slide3Highlight1;
  final String slide3Highlight2;
  final String slideLabelTemplate;

  final String collectionPlanner;
  final String readyToPlan;
  final String estimatePotential;
  final String startCalculation;

  final String calculatorTitle;
  final String calculatorBody;
  final String historyTitle;
  final String historyEmpty;
  final String guideTitle;
  final String guideBody;

  final String languageLabel;
  final String chooseLanguage;
  final String chooseLanguageSubtitle;
  final String searchLanguageHint;
  final String noLanguagesFound;
  final String languageUpdatedPrefix;

  final String premiumTitle;
  final String premiumBannerTitle;
  final String premiumBannerSubtitle;
  final String premiumActiveBadge;
  final String premiumHeroTitle;
  final String premiumHeroSubtitle;
  final String monthlyPlan;
  final String yearlyPlan;
  final String perMonth;
  final String perYear;
  final String billedMonthly;
  final String billedYearly;
  final String bestValueSave;
  final String includedTitle;
  final String featureUnlimited;
  final String featureExport;
  final String featureAnalytics;
  final String featureMultiRoof;
  final String featureAdFree;
  final String subscribeNow;
  final String currentPlan;
  final String restorePurchase;
  final String purchaseRestored;
  final String noActivePurchaseFound;
  final String cancelSubscription;
  final String cancelConfirmTitle;
  final String cancelConfirmBody;
  final String keepPlan;
  final String confirmCancel;
  final String subscriptionCanceled;
  final String checkoutTitle;
  final String paymentMethodLabel;
  final String demoCheckoutNote;
  final String confirmPurchase;
  final String purchaseSuccessTitle;
  final String purchaseSuccessBody;
  final String transactionIdLabel;
  final String validUntilLabel;
  final String done;
  final String planActiveMessage;

  final String greetingMorning;
  final String greetingAfternoon;
  final String greetingEvening;
  final String greetingNight;
  final String welcomeSubtitle;
  final String welcomeContinue;
  final String editProfile;
  final String editProfileSubtitle;
  final String yourNameLabel;
  final String yourNameHint;
  final String chooseAvatarLabel;
  final String saveProfile;
  final String statOffline;
  final String statSizing;
  final String statLanguages;
}

const Map<String, _LocalizedStrings> _translations = {
  'en': _enStrings,
  'ta': _taStrings,
  'hi': _hiStrings,
  'te': _teStrings,
  'ml': _mlStrings,
  'kn': _knStrings,
  'es': _esStrings,
};

const _enStrings = _LocalizedStrings(
  appTitle: 'RainWater Calculator',
  appName: 'RainWater',
  navHome: 'Home',
  navCalculate: 'Calculate',
  navHistory: 'History',
  navGuide: 'Guide',
  skip: 'Skip',
  next: 'Next',
  getStarted: 'Get Started',
  slide1Badge: 'HARVEST SMARTER',
  slide1Title: 'Capture Every\nRaindrop',
  slide1Description:
      'Turn your rooftop into a dependable water source. Estimate annual rainwater collection using your roof area and local rainfall.',
  slide1Highlight1: 'Roof Area',
  slide1Highlight2: 'Works Offline',
  slide2Badge: 'PRECISION SIZING',
  slide2Title: 'Plan Tank & Roof\nCapacity',
  slide2Description:
      'Compare roof surface coefficients and storage tank sizes side by side so you can catch more water during peak rains.',
  slide2Highlight1: 'Tank Sizing',
  slide2Highlight2: 'Runoff Factors',
  slide3Badge: 'SUSTAINABLE IMPACT',
  slide3Title: 'Track Savings &\nWater Goals',
  slide3Description:
      'Keep your past calculations handy, review water-saving progress over time, and follow practical harvesting tips anywhere.',
  slide3Highlight1: 'Saved History',
  slide3Highlight2: 'Harvest Guide',
  slideLabelTemplate: 'Slide {current} of {total}',
  collectionPlanner: 'Collection planner',
  readyToPlan: 'READY TO PLAN?',
  estimatePotential: 'Estimate your rainwater potential',
  startCalculation: 'Start calculation',
  calculatorTitle: 'Rainwater calculator',
  calculatorBody: 'Calculator',
  historyTitle: 'History',
  historyEmpty: 'No saved calculations',
  guideTitle: 'Water guide',
  guideBody: 'Harvesting tips',
  languageLabel: 'Language',
  chooseLanguage: 'Choose language',
  chooseLanguageSubtitle: 'Select your preferred app language',
  searchLanguageHint: 'Search language...',
  noLanguagesFound: 'No matching languages found',
  languageUpdatedPrefix: 'Language set to',
  premiumTitle: 'RainWater Pro',
  premiumBannerTitle: 'Upgrade to Pro',
  premiumBannerSubtitle: 'Monthly & yearly plans with smart reports',
  premiumActiveBadge: 'PRO ACTIVE',
  premiumHeroTitle: 'Unlock Full\nHarvesting Power',
  premiumHeroSubtitle:
      'Get unlimited saved plans, PDF & CSV exports, and deeper rainfall insights.',
  monthlyPlan: 'Monthly',
  yearlyPlan: 'Yearly',
  perMonth: '/ mo',
  perYear: '/ yr',
  billedMonthly: 'Flexible monthly billing',
  billedYearly: r'$3.33/mo billed annually',
  bestValueSave: 'BEST VALUE • SAVE 33%',
  includedTitle: 'Everything included in Pro',
  featureUnlimited: 'Unlimited saved calculations & history',
  featureExport: 'Export PDF & CSV water reports',
  featureAnalytics: 'Advanced rainfall & tank sizing insights',
  featureMultiRoof: 'Multi-roof comparison workspace',
  featureAdFree: 'Ad-free experience & priority updates',
  subscribeNow: 'Subscribe Now',
  currentPlan: 'Current Plan',
  restorePurchase: 'Restore Purchase',
  purchaseRestored: 'Active subscription restored.',
  noActivePurchaseFound: 'No active subscription found on this device.',
  cancelSubscription: 'Cancel Subscription',
  cancelConfirmTitle: 'Cancel Pro subscription?',
  cancelConfirmBody: 'You can re-subscribe to Monthly or Yearly at any time.',
  keepPlan: 'Keep Plan',
  confirmCancel: 'Cancel Plan',
  subscriptionCanceled: 'Subscription canceled.',
  checkoutTitle: 'Confirm Subscription',
  paymentMethodLabel: 'Payment method',
  demoCheckoutNote: 'Demo checkout — stored locally, no real charge.',
  confirmPurchase: 'Confirm Purchase',
  purchaseSuccessTitle: 'Welcome to Pro!',
  purchaseSuccessBody: 'Your RainWater Pro subscription is now active.',
  transactionIdLabel: 'Transaction ID',
  validUntilLabel: 'Valid until',
  done: 'Done',
  planActiveMessage: 'You are currently subscribed to this plan.',
  greetingMorning: 'Good morning',
  greetingAfternoon: 'Good afternoon',
  greetingEvening: 'Good evening',
  greetingNight: 'Welcome back',
  welcomeSubtitle: 'Ready to make every raindrop count today?',
  welcomeContinue: 'Continue to Dashboard',
  editProfile: 'Edit Profile',
  editProfileSubtitle: 'Personalize your name and profile picture',
  yourNameLabel: 'Your name',
  yourNameHint: 'Enter your name',
  chooseAvatarLabel: 'Choose profile picture',
  saveProfile: 'Save Profile',
  statOffline: 'Offline Ready',
  statSizing: 'Smart Sizing',
  statLanguages: '7 Languages',
);

const _taStrings = _LocalizedStrings(
  appTitle: 'மழைநீர் கணிப்பான்',
  appName: 'மழைநீர்',
  navHome: 'முகப்பு',
  navCalculate: 'கணக்கிடு',
  navHistory: 'வரலாறு',
  navGuide: 'வழிகாட்டி',
  skip: 'தவிர்',
  next: 'அடுத்து',
  getStarted: 'தொடங்குக',
  slide1Badge: 'புத்திசாலி சேமிப்பு',
  slide1Title: 'ஒவ்வொரு மழைத்துளியையும்\nசேமியுங்கள்',
  slide1Description:
      'உங்கள் கூரையை நம்பகமான நீர் ஆதாரமாக மாற்றுங்கள். கூரை பரப்பளவு மற்றும் மழையளவைக் கொண்டு ஆண்டு சேகரிப்பை கணக்கிடுங்கள்.',
  slide1Highlight1: 'கூரை பரப்பளவு',
  slide1Highlight2: 'ஆஃப்லைன் பயன்பாடு',
  slide2Badge: 'துல்லியமான அளவு',
  slide2Title: 'தொட்டி & கூரை\nதிறனைத் திட்டமிடு',
  slide2Description:
      'கூரை மேற்பரப்பு குணகங்கள் மற்றும் சேமிப்பு தொட்டி அளவுகளை ஒப்பிட்டு அதிகபட்ச மழைநீரைச் சேகரியுங்கள்.',
  slide2Highlight1: 'தொட்டி அளவு',
  slide2Highlight2: 'ஓட்டக் காரணி',
  slide3Badge: 'நிலையான எதிர்காலம்',
  slide3Title: 'சேமிப்பையும் இலக்கையும்\nகண்காணியுங்கள்',
  slide3Description:
      'முந்தைய கணக்கீடுகளைப் பாதுகாப்பாக வைத்து, நீர் சேமிப்பு முன்னேற்றத்தைப் பார்த்து, எளிய வழிகாட்டிகளைப் பின்பற்றுங்கள்.',
  slide3Highlight1: 'சேமித்த வரலாறு',
  slide3Highlight2: 'சேகரிப்பு வழிகாட்டி',
  slideLabelTemplate: 'பக்கம் {current} / {total}',
  collectionPlanner: 'சேகரிப்புத் திட்டமிடுபவர்',
  readyToPlan: 'திட்டமிடத் தயாரா?',
  estimatePotential: 'உங்கள் மழைநீர் சேமிப்புத் திறனைக் கணக்கிடுங்கள்',
  startCalculation: 'கணக்கீட்டைத் தொடங்கு',
  calculatorTitle: 'மழைநீர் கணிப்பான்',
  calculatorBody: 'கணிப்பான்',
  historyTitle: 'வரலாறு',
  historyEmpty: 'சேமித்த கணக்கீடுகள் இல்லை',
  guideTitle: 'நீர் வழிகாட்டி',
  guideBody: 'மழைநீர் சேகரிப்பு குறிப்புகள்',
  languageLabel: 'மொழி',
  chooseLanguage: 'மொழியைத் தேர்ந்தெடுக்கவும்',
  chooseLanguageSubtitle: 'உங்கள் விருப்ப மொழியைத் தேர்வுசெய்யவும்',
  searchLanguageHint: 'மொழியைத் தேடுங்கள்...',
  noLanguagesFound: 'பொருத்தமான மொழி கிடைக்கவில்லை',
  languageUpdatedPrefix: 'மொழி மாற்றப்பட்டது:',
  premiumTitle: 'மழைநீர் ப்ரோ',
  premiumBannerTitle: 'ப்ரோவிற்கு மேம்படுத்துக',
  premiumBannerSubtitle: 'மாதாந்திர & வருடாந்திர திட்டங்கள்',
  premiumActiveBadge: 'ப்ரோ செயலில்',
  premiumHeroTitle: 'முழு சேகரிப்புத்\nதிறனைத் திறக்கவும்',
  premiumHeroSubtitle:
      'வரம்பற்ற சேமித்த திட்டங்கள், PDF & CSV அறிக்கைகள் மற்றும் ஆழமான மழை பகுப்பாய்வு.',
  monthlyPlan: 'மாதாந்திரம்',
  yearlyPlan: 'வருடாந்திரம்',
  perMonth: '/ மாதம்',
  perYear: '/ ஆண்டு',
  billedMonthly: 'நெகிழ்வான மாதாந்திர கட்டணம்',
  billedYearly: r'$3.33/மாதம் வருடாந்திர கட்டணம்',
  bestValueSave: 'சிறந்த மதிப்பு • 33% சேமிப்பு',
  includedTitle: 'ப்ரோவில் உள்ள வசதிகள்',
  featureUnlimited: 'வரம்பற்ற கணக்கீடுகள் & வரலாறு',
  featureExport: 'PDF & CSV நீர் அறிக்கைகள் ஏற்றுமதி',
  featureAnalytics: 'மேம்பட்ட மழை & தொட்டி பகுப்பாய்வு',
  featureMultiRoof: 'பல கூரை ஒப்பீட்டு வசதி',
  featureAdFree: 'விளம்பரமற்ற அனுபவம் & முன்னுரிமை புதுப்பிப்புகள்',
  subscribeNow: 'இப்போது சந்தா சேருங்கள்',
  currentPlan: 'தற்போதைய திட்டம்',
  restorePurchase: 'கொள்முதலை மீட்டெடு',
  purchaseRestored: 'செயலில் உள்ள சந்தா மீட்டெடுக்கப்பட்டது.',
  noActivePurchaseFound: 'செயலில் உள்ள சந்தா எதுவும் இல்லை.',
  cancelSubscription: 'சந்தாவை ரத்து செய்',
  cancelConfirmTitle: 'ப்ரோ சந்தாவை ரத்து செய்யவா?',
  cancelConfirmBody: 'நீங்கள் எப்போது வேண்டுமானாலும் மீண்டும் சந்தா சேரலாம்.',
  keepPlan: 'திட்டத்தை வைத்திரு',
  confirmCancel: 'ரத்து செய்',
  subscriptionCanceled: 'சந்தா ரத்து செய்யப்பட்டது.',
  checkoutTitle: 'சந்தாவை உறுதிசெய்யவும்',
  paymentMethodLabel: 'கட்டண முறை',
  demoCheckoutNote: 'டெமோ கட்டணம் — உள்ளூரில் சேமிக்கப்படும், உண்மையான கட்டணம் இல்லை.',
  confirmPurchase: 'கொள்முதலை உறுதிசெய்',
  purchaseSuccessTitle: 'ப்ரோவிற்கு வரவேற்கிறோம்!',
  purchaseSuccessBody: 'உங்கள் மழைநீர் ப்ரோ சந்தா இப்போது செயலில் உள்ளது.',
  transactionIdLabel: 'பரிவர்த்தனை எண்',
  validUntilLabel: 'செல்லுபடியாகும் தேதி',
  done: 'முடிந்தது',
  planActiveMessage: 'நீங்கள் தற்போது இந்த திட்டத்தில் உள்ளீர்கள்.',
  greetingMorning: 'காலை வணக்கம்',
  greetingAfternoon: 'மதிய வணக்கம்',
  greetingEvening: 'மாலை வணக்கம்',
  greetingNight: 'மீண்டும் வருக',
  welcomeSubtitle: 'இன்று ஒவ்வொரு மழைத்துளியையும் சேமிக்கத் தயாரா?',
  welcomeContinue: 'முகப்பிற்குச் செல்லவும்',
  editProfile: 'சுயவிவரத்தைத் திருத்து',
  editProfileSubtitle: 'உங்கள் பெயர் மற்றும் சுயவிவரப் படத்தை மாற்றவும்',
  yourNameLabel: 'உங்கள் பெயர்',
  yourNameHint: 'பெயரை உள்ளிடவும்',
  chooseAvatarLabel: 'சுயவிவரப் படத்தைத் தேர்ந்தெடுக்கவும்',
  saveProfile: 'சேமி',
  statOffline: 'ஆஃப்லைன்',
  statSizing: 'துல்லிய அளவு',
  statLanguages: '7 மொழிகள்',
);

const _hiStrings = _LocalizedStrings(
  appTitle: 'वर्षा जल कैलकुलेटर',
  appName: 'रेनवॉटर',
  navHome: 'होम',
  navCalculate: 'गणना',
  navHistory: 'इतिहास',
  navGuide: 'गाइड',
  skip: 'छोड़ें',
  next: 'आगे',
  getStarted: 'शुरू करें',
  slide1Badge: 'स्मार्ट जल संचयन',
  slide1Title: 'हर बारिश की बूंद\nको सहेजें',
  slide1Description:
      'अपनी छत को भरोसेमंद जल स्रोत बनाएं। छत के क्षेत्रफल और स्थानीय वर्षा के आधार पर वार्षिक संग्रह क्षमता का अनुमान लगाएं।',
  slide1Highlight1: 'छत क्षेत्रफल',
  slide1Highlight2: 'ऑफ़लाइन तैयार',
  slide2Badge: 'सटीक क्षमता योजना',
  slide2Title: 'टैंक और छत की\nक्षमता की योजना बनाएं',
  slide2Description:
      'छत की सतह के गुणांक और टैंक आकारों की तुलना करें ताकि तेज़ बारिश में अधिक से अधिक पानी जमा हो सके।',
  slide2Highlight1: 'टैंक आकार',
  slide2Highlight2: 'अपवाह गुणांक',
  slide3Badge: 'सतत प्रभाव',
  slide3Title: 'बचत और जल लक्ष्य\nट्रैक करें',
  slide3Description:
      'अपनी पिछली गणनाएँ संभाल कर रखें, समय के साथ पानी की बचत देखें और आसान जल संचयन सुझाव पढ़ें।',
  slide3Highlight1: 'सहेजा गया इतिहास',
  slide3Highlight2: 'संचयन गाइड',
  slideLabelTemplate: 'स्लाइड {current} / {total}',
  collectionPlanner: 'जल संग्रह योजनाकार',
  readyToPlan: 'योजना के लिए तैयार?',
  estimatePotential: 'अपनी वर्षा जल संचयन क्षमता का अनुमान लगाएं',
  startCalculation: 'गणना शुरू करें',
  calculatorTitle: 'वर्षा जल कैलकुलेटर',
  calculatorBody: 'कैलकुलेटर',
  historyTitle: 'इतिहास',
  historyEmpty: 'कोई सहेजी गई गणना नहीं',
  guideTitle: 'जल गाइड',
  guideBody: 'जल संचयन सुझाव',
  languageLabel: 'भाषा',
  chooseLanguage: 'भाषा चुनें',
  chooseLanguageSubtitle: 'अपनी पसंदीदा ऐप भाषा चुनें',
  searchLanguageHint: 'भाषा खोजें...',
  noLanguagesFound: 'कोई मिलती भाषा नहीं मिली',
  languageUpdatedPrefix: 'भाषा सेट की गई:',
  premiumTitle: 'रेनवॉटर प्रो',
  premiumBannerTitle: 'प्रो में अपग्रेड करें',
  premiumBannerSubtitle: 'मासिक और वार्षिक प्लान उपलब्ध',
  premiumActiveBadge: 'प्रो सक्रिय',
  premiumHeroTitle: 'पूरी जल संचयन\nशक्ति अनलॉक करें',
  premiumHeroSubtitle:
      'असीमित सहेजे गए प्लान, PDF व CSV रिपोर्ट और उन्नत वर्षा विश्लेषण पाएं।',
  monthlyPlan: 'मासिक',
  yearlyPlan: 'वार्षिक',
  perMonth: '/ माह',
  perYear: '/ वर्ष',
  billedMonthly: 'लचीला मासिक बिलिंग',
  billedYearly: r'$3.33/माह वार्षिक बिलिंग',
  bestValueSave: 'सर्वोत्तम मूल्य • 33% बचत',
  includedTitle: 'प्रो में क्या शामिल है',
  featureUnlimited: 'असीमित सहेजी गई गणनाएँ और इतिहास',
  featureExport: 'PDF और CSV रिपोर्ट एक्सपोर्ट करें',
  featureAnalytics: 'उन्नत वर्षा और टैंक आकार सुझाव',
  featureMultiRoof: 'मल्टी-रूफ़ तुलना सुविधा',
  featureAdFree: 'विज्ञापन-मुक्त अनुभव और तेज़ अपडेट',
  subscribeNow: 'अभी सब्सक्राइब करें',
  currentPlan: 'वर्तमान प्लान',
  restorePurchase: 'खरीदारी पुनर्स्थापित करें',
  purchaseRestored: 'सक्रिय सदस्यता पुनर्स्थापित हो गई।',
  noActivePurchaseFound: 'इस डिवाइस पर कोई सक्रिय सदस्यता नहीं मिली।',
  cancelSubscription: 'सदस्यता रद्द करें',
  cancelConfirmTitle: 'प्रो सदस्यता रद्द करें?',
  cancelConfirmBody: 'आप कभी भी मासिक या वार्षिक प्लान फिर से चुन सकते हैं।',
  keepPlan: 'प्लान जारी रखें',
  confirmCancel: 'रद्द करें',
  subscriptionCanceled: 'सदस्यता रद्द कर दी गई।',
  checkoutTitle: 'सदस्यता की पुष्टि करें',
  paymentMethodLabel: 'भुगतान विधि',
  demoCheckoutNote: 'डेमो चेकआउट — लोकल रूप से सहेजा गया, कोई वास्तविक शुल्क नहीं।',
  confirmPurchase: 'खरीदारी की पुष्टि करें',
  purchaseSuccessTitle: 'प्रो में आपका स्वागत है!',
  purchaseSuccessBody: 'आपकी रेनवॉटर प्रो सदस्यता अब सक्रिय है।',
  transactionIdLabel: 'लेनदेन आईडी',
  validUntilLabel: 'वैधता तिथि',
  done: 'पूर्ण',
  planActiveMessage: 'आप वर्तमान में इस प्लान के सदस्य हैं।',
  greetingMorning: 'सुप्रभात',
  greetingAfternoon: 'नमस्ते',
  greetingEvening: 'शुभ संध्या',
  greetingNight: 'फिर से स्वागत है',
  welcomeSubtitle: 'क्या आप आज हर बारिश की बूंद सहेजने के लिए तैयार हैं?',
  welcomeContinue: 'डैशबोर्ड पर जाएं',
  editProfile: 'प्रोफ़ाइल संपादित करें',
  editProfileSubtitle: 'अपना नाम और प्रोफ़ाइल चित्र चुनें',
  yourNameLabel: 'आपका नाम',
  yourNameHint: 'अपना नाम लिखें',
  chooseAvatarLabel: 'प्रोफ़ाइल चित्र चुनें',
  saveProfile: 'प्रोफ़ाइल सहेजें',
  statOffline: 'ऑफ़लाइन तैयार',
  statSizing: 'स्मार्ट प्लानिंग',
  statLanguages: '7 भाषाएँ',
);

const _teStrings = _LocalizedStrings(
  appTitle: 'వర్షపు నీటి కాలిక్యులేటర్',
  appName: 'రెయిన్‌వాటర్',
  navHome: 'హోమ్',
  navCalculate: 'లెక్కించు',
  navHistory: 'చరిత్ర',
  navGuide: 'గైడ్',
  skip: 'దాటవేయి',
  next: 'తదుపరి',
  getStarted: 'ప్రారంభించండి',
  slide1Badge: 'స్మార్ట్ సేకరణ',
  slide1Title: 'ప్రతి వర్షపు చుక్కను\nసేకరించండి',
  slide1Description:
      'మీ పైకప్పును నమ్మకమైన నీటి వనరుగా మార్చండి. పైకప్పు విస్తీర్ణం మరియు స్థానిక వర్షపాతం ఆధారంగా వార్షిక సేకరణను అంచనా వేయండి.',
  slide1Highlight1: 'పైకప్పు వైశాల్యం',
  slide1Highlight2: 'ఆఫ్‌లైన్ సిద్ధం',
  slide2Badge: 'ఖచ్చితమైన పరిమాణం',
  slide2Title: 'ట్యాంక్ & పైకప్పు\nసామర్థ్యాన్ని ప్లాన్ చేయండి',
  slide2Description:
      'ఎక్కువ వర్షపు నీటిని సేకరించేందుకు పైకప్పు పదార్థాలు మరియు ట్యాంక్ పరిమాణాలను సరిపోల్చండి.',
  slide2Highlight1: 'ట్యాంక్ పరిమాణం',
  slide2Highlight2: 'రన్‌ఆఫ్ కారకాలు',
  slide3Badge: 'సుస్థిర ప్రభావం',
  slide3Title: 'పొదుపు & నీటి లక్ష్యాలను\nట్రాక్ చేయండి',
  slide3Description:
      'గత లెక్కలను భద్రపరుచుకుని, నీటి పొదుపు పురోగతిని సమీక్షించి, ఉపయోగకరమైన సూచనలను అనుసరించండి.',
  slide3Highlight1: 'సేవ్ చేసిన చరిత్ర',
  slide3Highlight2: 'సేకరణ గైడ్',
  slideLabelTemplate: 'స్లైడ్ {current} / {total}',
  collectionPlanner: 'సేకరణ ప్రణాళికాకర్త',
  readyToPlan: 'ప్లాన్ చేయడానికి సిద్ధమా?',
  estimatePotential: 'మీ వర్షపు నీటి సామర్థ్యాన్ని అంచనా వేయండి',
  startCalculation: 'లెక్కింపు ప్రారంభించండి',
  calculatorTitle: 'వర్షపు నీటి కాలిక్యులేటర్',
  calculatorBody: 'కాలిక్యులేటర్',
  historyTitle: 'చరిత్ర',
  historyEmpty: 'సేవ్ చేసిన లెక్కలు లేవు',
  guideTitle: 'నీటి గైడ్',
  guideBody: 'వర్షపు నీటి సంరక్షణ చిట్కాలు',
  languageLabel: 'భాష',
  chooseLanguage: 'భాషను ఎంచుకోండి',
  chooseLanguageSubtitle: 'మీకు ఇష్టమైన యాప్ భాషను ఎంచుకోండి',
  searchLanguageHint: 'భాషను వెతకండి...',
  noLanguagesFound: 'భాషలు ఏవీ కనుగొనబడలేదు',
  languageUpdatedPrefix: 'భాష మార్చబడింది:',
  premiumTitle: 'రెయిన్‌వాటర్ ప్రో',
  premiumBannerTitle: 'ప్రోకు అప్‌గ్రేడ్ చేయండి',
  premiumBannerSubtitle: 'నెలవారీ & వార్షిక ప్లాన్‌లు',
  premiumActiveBadge: 'ప్రో యాక్టివ్',
  premiumHeroTitle: 'పూర్తి సేకరణ\nసామర్థ్యాన్ని అన్‌లాక్ చేయండి',
  premiumHeroSubtitle:
      'అపరిమిత లెక్కలు, PDF & CSV రిపోర్టులు మరియు లోతైన వర్షపు విశ్లేషణ పొందండి.',
  monthlyPlan: 'నెలవారీ',
  yearlyPlan: 'వార్షిక',
  perMonth: '/ నెల',
  perYear: '/ సం.',
  billedMonthly: 'సరళమైన నెలవారీ బిల్లింగ్',
  billedYearly: r'$3.33/నెల వార్షిక బిల్లింగ్',
  bestValueSave: 'ఉత్తమ విలువ • 33% ఆదా',
  includedTitle: 'ప్రోలో లభించేవి',
  featureUnlimited: 'అపరిమిత లెక్కలు & చరిత్ర',
  featureExport: 'PDF & CSV రిపోర్ట్ ఎగుమతి',
  featureAnalytics: 'అధునాతన వర్షపు & ట్యాంక్ విశ్లేషణ',
  featureMultiRoof: 'మల్టీ-రూఫ్ పోలిక',
  featureAdFree: 'ప్రకటనలు లేని అనుభవం',
  subscribeNow: 'ఇప్పుడే సబ్‌స్క్రైబ్ చేయండి',
  currentPlan: 'ప్రస్తుత ప్లాన్',
  restorePurchase: 'కొనుగోలును పునరుద్ధరించండి',
  purchaseRestored: 'యాక్టివ్ సబ్‌స్క్రిప్షన్ పునరుద్ధరించబడింది.',
  noActivePurchaseFound: 'యాక్టివ్ సబ్‌స్క్రిప్షన్ కనుగొనబడలేదు.',
  cancelSubscription: 'సబ్‌స్క్రిప్షన్ రద్దు చేయండి',
  cancelConfirmTitle: 'ప్రో సబ్‌స్క్రిప్షన్ రద్దు చేయాలా?',
  cancelConfirmBody: 'మీరు ఎప్పుడైనా మళ్లీ సబ్‌స్క్రైబ్ చేయవచ్చు.',
  keepPlan: 'ప్లాన్ ఉంచండి',
  confirmCancel: 'రద్దు చేయండి',
  subscriptionCanceled: 'సబ్‌స్క్రిప్షన్ రద్దు చేయబడింది.',
  checkoutTitle: 'సబ్‌స్క్రిప్షన్ నిర్ధారించండి',
  paymentMethodLabel: 'చెల్లింపు విధానం',
  demoCheckoutNote: 'డెమో చెకౌట్ — నిజమైన ఛార్జీ ఉండదు.',
  confirmPurchase: 'కొనుగోలును నిర్ధారించండి',
  purchaseSuccessTitle: 'ప్రోకు స్వాగతం!',
  purchaseSuccessBody: 'మీ రెయిన్‌వాటర్ ప్రో సబ్‌స్క్రిప్షన్ యాక్టివ్ అయ్యింది.',
  transactionIdLabel: 'లావాదేవీ ఐడీ',
  validUntilLabel: 'చెల్లుబాటు తేదీ',
  done: 'పూర్తి',
  planActiveMessage: 'మీరు ప్రస్తుతం ఈ ప్లాన్‌లో ఉన్నారు.',
  greetingMorning: 'శుభోదయం',
  greetingAfternoon: 'శుభ మధ్యాహ్నం',
  greetingEvening: 'శుభ సాయంత్రం',
  greetingNight: 'తిరిగి స్వాగతం',
  welcomeSubtitle: 'ఈరోజు ప్రతి వర్షపు చుక్కను సేకరించడానికి సిద్ధమా?',
  welcomeContinue: 'డ్యాష్‌బోర్డ్‌కు వెళ్లండి',
  editProfile: 'ప్రొఫైల్ సవరించండి',
  editProfileSubtitle: 'మీ పేరు మరియు ప్రొఫైల్ చిత్రాన్ని మార్చండి',
  yourNameLabel: 'మీ పేరు',
  yourNameHint: 'మీ పేరును నమోదు చేయండి',
  chooseAvatarLabel: 'ప్రొఫైల్ చిత్రాన్ని ఎంచుకోండి',
  saveProfile: 'ప్రొఫైల్ సేవ్ చేయండి',
  statOffline: 'ఆఫ్‌లైన్ సిద్ధం',
  statSizing: 'స్మార్ట్ సైజింగ్',
  statLanguages: '7 భాషలు',
);

const _mlStrings = _LocalizedStrings(
  appTitle: 'മഴവെള്ള കാൽക്കുലേറ്റർ',
  appName: 'റെയിൻവാട്ടർ',
  navHome: 'ഹോം',
  navCalculate: 'കണക്കാക്കുക',
  navHistory: 'ചരിത്രം',
  navGuide: 'ഗൈഡ്',
  skip: 'ഒഴിവാക്കുക',
  next: 'അടുത്തത്',
  getStarted: 'ആരംഭിക്കുക',
  slide1Badge: 'സ്മാർട്ട് സംഭരണം',
  slide1Title: 'ഓരോ മഴത്തുള്ളിയും\nശേഖരിക്കൂ',
  slide1Description:
      'നിങ്ങളുടെ മേൽക്കൂരയെ വിശ്വസനീയമായ ജലസ്രോതസ്സാക്കൂ. മേൽക്കൂര വിസ്തീർണ്ണവും മഴയും ഉപയോഗിച്ച് വാർഷിക ശേഖരണം കണക്കാക്കൂ.',
  slide1Highlight1: 'മേൽക്കൂര വിസ്തീർണ്ണം',
  slide1Highlight2: 'ഓഫ്‌ലൈൻ പിന്തുണ',
  slide2Badge: 'കൃത്യമായ അളവ്',
  slide2Title: 'ടാങ്ക് & മേൽക്കൂര\nശേഷി പ്ലാൻ ചെയ്യൂ',
  slide2Description:
      'കനത്ത മഴയിൽ കൂടുതൽ ജലം ശേഖരിക്കാൻ മേൽക്കൂര ഘടകങ്ങളും ടാങ്ക് വലുപ്പങ്ങളും താരതമ്യം ചെയ്യൂ.',
  slide2Highlight1: 'ടാങ്ക് വലുപ്പം',
  slide2Highlight2: 'റൺഓഫ് ഘടകങ്ങൾ',
  slide3Badge: 'സുസ്ഥിര ഭാവി',
  slide3Title: 'സമ്പാദ്യവും ലക്ഷ്യങ്ങളും\nപിന്തുടരൂ',
  slide3Description:
      'പഴയ കണക്കുകൂട്ടലുകൾ സൂക്ഷിച്ചുവെക്കൂ, ജലസംരക്ഷണ പുരോഗതി കാണൂ, ഉപയോഗപ്രദമായ മാർഗ്ഗനിർദ്ദേശങ്ങൾ വായിക്കൂ.',
  slide3Highlight1: 'സേവ് ചെയ്ത ചരിത്രം',
  slide3Highlight2: 'സംഭരണ ഗൈഡ്',
  slideLabelTemplate: 'സ്ലൈഡ് {current} / {total}',
  collectionPlanner: 'സംഭരണ പ്ലാനർ',
  readyToPlan: 'പ്ലാൻ ചെയ്യാൻ തയ്യാറാണോ?',
  estimatePotential: 'നിങ്ങളുടെ മഴവെള്ള സംഭരണ ശേഷി കണക്കാക്കൂ',
  startCalculation: 'കണക്കുകൂട്ടൽ തുടങ്ങുക',
  calculatorTitle: 'മഴവെള്ള കാൽക്കുലേറ്റർ',
  calculatorBody: 'കാൽക്കുലേറ്റർ',
  historyTitle: 'ചരിത്രം',
  historyEmpty: 'സേവ് ചെയ്ത കണക്കുകൂട്ടലുകളില്ല',
  guideTitle: 'ജല ഗൈഡ്',
  guideBody: 'മഴവെള്ള സംഭരണ നിർദ്ദേശങ്ങൾ',
  languageLabel: 'ഭാഷ',
  chooseLanguage: 'ഭാഷ തിരഞ്ഞെടുക്കുക',
  chooseLanguageSubtitle: 'നിങ്ങളുടെ പ്രിയപ്പെട്ട ആപ്പ് ഭാഷ തിരഞ്ഞെടുക്കൂ',
  searchLanguageHint: 'ഭാഷ തിരയുക...',
  noLanguagesFound: 'ഭാഷകളൊന്നും കണ്ടെത്തിയില്ല',
  languageUpdatedPrefix: 'ഭാഷ മാറ്റി:',
  premiumTitle: 'റെയിൻവാട്ടർ പ്രോ',
  premiumBannerTitle: 'പ്രോയിലേക്ക് അപ്ഗ്രേഡ് ചെയ്യൂ',
  premiumBannerSubtitle: 'പ്രതിമാസ, വാർഷിക പ്ലാനുകൾ',
  premiumActiveBadge: 'പ്രോ സജീവം',
  premiumHeroTitle: 'പൂർണ്ണ സംഭരണ\nശേഷി തുറക്കൂ',
  premiumHeroSubtitle:
      'പരിധിയില്ലാത്ത കണക്കുകളും PDF/CSV റിപ്പോർട്ടുകളും മഴ വിശകലനവും നേടൂ.',
  monthlyPlan: 'പ്രതിമാസം',
  yearlyPlan: 'വാർഷികം',
  perMonth: '/ മാസം',
  perYear: '/ വർഷം',
  billedMonthly: 'ലളിതമായ പ്രതിമാസ ബില്ലിംഗ്',
  billedYearly: r'$3.33/മാസം വാർഷിക ബില്ലിംഗ്',
  bestValueSave: 'മികച്ച മൂല്യം • 33% ലാഭം',
  includedTitle: 'പ്രോയിൽ ഉൾപ്പെടുന്നവ',
  featureUnlimited: 'പരിധിയില്ലാത്ത കണക്കുകൂട്ടലുകളും ചരിത്രവും',
  featureExport: 'PDF & CSV റിപ്പോർട്ട് കയറ്റുമതി',
  featureAnalytics: 'വിപുലമായ മഴ & ടാങ്ക് വിശകലനം',
  featureMultiRoof: 'മൾട്ടി-റൂഫ് താരതമ്യം',
  featureAdFree: 'പരസ്യങ്ങളില്ലാത്ത അനുഭവം',
  subscribeNow: 'ഇപ്പോൾ സബ്സ്ക്രൈബ് ചെയ്യൂ',
  currentPlan: 'നിലവിലെ പ്ലാൻ',
  restorePurchase: 'വാങ്ങൽ പുനഃസ്ഥാപിക്കൂ',
  purchaseRestored: 'സജീവ സബ്സ്ക്രിപ്ഷൻ പുനഃസ്ഥാപിച്ചു.',
  noActivePurchaseFound: 'സജീവ സബ്സ്ക്രിപ്ഷൻ കണ്ടെത്തിയില്ല.',
  cancelSubscription: 'സബ്സ്ക്രിപ്ഷൻ റദ്ദാക്കുക',
  cancelConfirmTitle: 'പ്രോ സബ്സ്ക്രിപ്ഷൻ റദ്ദാക്കണോ?',
  cancelConfirmBody: 'എപ്പോൾ വേണമെങ്കിലും വീണ്ടും സബ്സ്ക്രൈബ് ചെയ്യാം.',
  keepPlan: 'പ്ലാൻ തുടരുക',
  confirmCancel: 'റദ്ദാക്കുക',
  subscriptionCanceled: 'സബ്സ്ക്രിപ്ഷൻ റദ്ദാക്കി.',
  checkoutTitle: 'സബ്സ്ക്രിപ്ഷൻ സ്ഥിരീകരിക്കുക',
  paymentMethodLabel: 'പേയ്മെന്റ് രീതി',
  demoCheckoutNote: 'ഡെമോ ചെക്കൗട്ട് — യഥാർത്ഥ ചാർജ് ഇല്ല.',
  confirmPurchase: 'വാങ്ങൽ സ്ഥിരീകരിക്കുക',
  purchaseSuccessTitle: 'പ്രോയിലേക്ക് സ്വാഗതം!',
  purchaseSuccessBody: 'നിങ്ങളുടെ റെയിൻവാട്ടർ പ്രോ സബ്സ്ക്രിപ്ഷൻ സജീവമായി.',
  transactionIdLabel: 'ഇടപാട് ഐഡി',
  validUntilLabel: 'കാലാവധി',
  done: 'ശരി',
  planActiveMessage: 'നിങ്ങൾ ഇപ്പോൾ ഈ പ്ലാനിലാണ്.',
  greetingMorning: 'സുപ്രഭാതം',
  greetingAfternoon: 'ശുഭ ഉച്ചയ്ക്ക്',
  greetingEvening: 'ശുഭ സായാഹ്നം',
  greetingNight: 'തിരികെ സ്വാഗതം',
  welcomeSubtitle: 'ഇന്ന് ഓരോ മഴത്തുള്ളിയും സംരക്ഷിക്കാൻ തയ്യാറാണോ?',
  welcomeContinue: 'ഡാഷ്‌ബോർഡിലേക്ക് പോകുക',
  editProfile: 'പ്രൊഫൈൽ തിരുത്തുക',
  editProfileSubtitle: 'നിങ്ങളുടെ പേരും പ്രൊഫൈൽ ചിത്രവും മാറ്റുക',
  yourNameLabel: 'നിങ്ങളുടെ പേര്',
  yourNameHint: 'പേര് നൽകുക',
  chooseAvatarLabel: 'പ്രൊഫൈൽ ചിത്രം തിരഞ്ഞെടുക്കൂ',
  saveProfile: 'സേവ് ചെയ്യുക',
  statOffline: 'ഓഫ്‌ലൈൻ',
  statSizing: 'സ്മാർട്ട് പ്ലാൻ',
  statLanguages: '7 ഭാഷകൾ',
);

const _knStrings = _LocalizedStrings(
  appTitle: 'ಮಳೆನೀರು ಕ್ಯಾಲ್ಕುಲೇಟರ್',
  appName: 'ರೈನ್‌ವಾಟರ್',
  navHome: 'ಮುಖಪುಟ',
  navCalculate: 'ಲೆಕ್ಕಹಾಕಿ',
  navHistory: 'ಇತಿಹಾಸ',
  navGuide: 'ಮಾರ್ಗದರ್ಶಿ',
  skip: 'ಬಿಟ್ಟುಬಿಡಿ',
  next: 'ಮುಂದೆ',
  getStarted: 'ಪ್ರಾರಂಭಿಸಿ',
  slide1Badge: 'ಸ್ಮಾರ್ಟ್ ಸಂಗ್ರಹ',
  slide1Title: 'ಪ್ರತಿ ಮಳೆಹನಿಯನ್ನು\nಸಂಗ್ರಹಿಸಿ',
  slide1Description:
      'ನಿಮ್ಮ ಛಾವಣಿಯನ್ನು ವಿಶ್ವಾಸಾರ್ಹ ನೀರಿನ ಮೂಲವಾಗಿ ಪರಿವರ್ತಿಸಿ. ಛಾವಣಿ ವಿಸ್ತೀರ್ಣ ಮತ್ತು ಸ್ಥಳೀಯ ಮಳೆಯ ಆಧಾರದ ಮೇಲೆ ವಾರ್ಷಿಕ ಸಂಗ್ರಹವನ್ನು ಅಂದಾಜಿಸಿ.',
  slide1Highlight1: 'ಛಾವಣಿ ವಿಸ್ತೀರ್ಣ',
  slide1Highlight2: 'ಆಫ್‌ಲೈನ್ ಸಿದ್ಧ',
  slide2Badge: 'ನಿಖರ ಯೋಜನೆ',
  slide2Title: 'ಟ್ಯಾಂಕ್ & ಛಾವಣಿ\nಸಾಮರ್ಥ್ಯ ಯೋಜಿಸಿ',
  slide2Description:
      'ಹೆಚ್ಚು ಮಳೆನೀರನ್ನು ಸಂಗ್ರಹಿಸಲು ಛಾವಣಿ ಗುಣಾಂಕಗಳು ಮತ್ತು ಟ್ಯಾಂಕ್ ಗಾತ್ರಗಳನ್ನು ಹೋಲಿಕೆ ಮಾಡಿ.',
  slide2Highlight1: 'ಟ್ಯಾಂಕ್ ಗಾತ್ರ',
  slide2Highlight2: 'ರನ್‌ಆಫ್ ಅಂಶಗಳು',
  slide3Badge: 'ಸ್ಥಿರ ಪರಿಣಾಮ',
  slide3Title: 'ಉಳಿತಾಯ & ಗುರಿಗಳನ್ನು\nಟ್ರ್ಯಾಕ್ ಮಾಡಿ',
  slide3Description:
      'ಹಳೆಯ ಲೆಕ್ಕಾಚಾರಗಳನ್ನು ಉಳಿಸಿ, ನೀರು ಉಳಿತಾಯ ಪ್ರಗತಿಯನ್ನು ಗಮನಿಸಿ ಮತ್ತು ಉಪಯುಕ್ತ ಸಲಹೆಗಳನ್ನು ಅನುಸರಿಸಿ.',
  slide3Highlight1: 'ಉಳಿಸಿದ ಇತಿಹಾಸ',
  slide3Highlight2: 'ಸಂಗ್ರಹ ಮಾರ್ಗದರ್ಶಿ',
  slideLabelTemplate: 'ಸ್ಲೈಡ್ {current} / {total}',
  collectionPlanner: 'ಸಂಗ್ರಹ ಯೋಜಕ',
  readyToPlan: 'ಯೋಜನೆಗೆ ಸಿದ್ಧವೇ?',
  estimatePotential: 'ನಿಮ್ಮ ಮಳೆನೀರು ಸಂಗ್ರಹ ಸಾಮರ್ಥ್ಯವನ್ನು ಅಂದಾಜಿಸಿ',
  startCalculation: 'ಲೆಕ್ಕಾಚಾರ ಪ್ರಾರಂಭಿಸಿ',
  calculatorTitle: 'ಮಳೆನೀರು ಕ್ಯಾಲ್ಕುಲೇಟರ್',
  calculatorBody: 'ಕ್ಯಾಲ್ಕುಲೇಟರ್',
  historyTitle: 'ಇತಿಹಾಸ',
  historyEmpty: 'ಉಳಿಸಿದ ಲೆಕ್ಕಾಚಾರಗಳಿಲ್ಲ',
  guideTitle: 'ನೀರಿನ ಮಾರ್ಗದರ್ಶಿ',
  guideBody: 'ಮಳೆನೀರು ಸಂಗ್ರಹ ಸಲಹೆಗಳು',
  languageLabel: 'ಭಾಷೆ',
  chooseLanguage: 'ಭಾಷೆ ಆಯ್ಕೆಮಾಡಿ',
  chooseLanguageSubtitle: 'ನಿಮ್ಮ ಇಷ್ಟದ ಆ್ಯಪ್ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ',
  searchLanguageHint: 'ಭಾಷೆ ಹುಡುಕಿ...',
  noLanguagesFound: 'ಯಾವುದೇ ಭಾಷೆ ಕಂಡುಬಂದಿಲ್ಲ',
  languageUpdatedPrefix: 'ಭಾಷೆ ಹೊಂದಿಸಲಾಗಿದೆ:',
  premiumTitle: 'ರೈನ್‌ವಾಟರ್ ಪ್ರೊ',
  premiumBannerTitle: 'ಪ್ರೊಗೆ ಅಪ್‌ಗ್ರೇಡ್ ಮಾಡಿ',
  premiumBannerSubtitle: 'ಮಾಸಿಕ ಮತ್ತು ವಾರ್ಷಿಕ ಯೋಜನೆಗಳು',
  premiumActiveBadge: 'ಪ್ರೊ ಸಕ್ರಿಯ',
  premiumHeroTitle: 'ಸಂಪೂರ್ಣ ಸಂಗ್ರಹ\nಸಾಮರ್ಥ್ಯ ಪಡೆಯಿರಿ',
  premiumHeroSubtitle:
      'ಅನಿಯಮಿತ ಲೆಕ್ಕಾಚಾರಗಳು, PDF/CSV ವರದಿಗಳು ಮತ್ತು ಆಳವಾದ ಮಳೆ ವಿಶ್ಲೇಷಣೆ ಪಡೆಯಿರಿ.',
  monthlyPlan: 'ಮಾಸಿಕ',
  yearlyPlan: 'ವಾರ್ಷಿಕ',
  perMonth: '/ ತಿಂಗಳು',
  perYear: '/ ವರ್ಷ',
  billedMonthly: 'ಸರಳ ಮಾಸಿಕ ಬಿಲ್ಲಿಂಗ್',
  billedYearly: r'$3.33/ತಿಂಗಳು ವಾರ್ಷಿಕ ಬಿಲ್ಲಿಂಗ್',
  bestValueSave: 'ಉತ್ತಮ ಮೌಲ್ಯ • 33% ಉಳಿತಾಯ',
  includedTitle: 'ಪ್ರೊನಲ್ಲಿ ಸೇರಿರುವುದು',
  featureUnlimited: 'ಅನಿಯಮಿತ ಲೆಕ್ಕಾಚಾರಗಳು & ಇತಿಹಾಸ',
  featureExport: 'PDF & CSV ವರದಿ ರಫ್ತು',
  featureAnalytics: 'ಉನ್ನತ ಮಳೆ & ಟ್ಯಾಂಕ್ ವಿಶ್ಲೇಷಣೆ',
  featureMultiRoof: 'ಬಹು-ಛಾವಣಿ ಹೋಲಿಕೆ',
  featureAdFree: 'ಜಾಹೀರಾತು ರಹಿತ ಅನುಭವ',
  subscribeNow: 'ಈಗ ಸಬ್‌ಸ್ಕ್ರೈಬ್ ಮಾಡಿ',
  currentPlan: 'ಪ್ರಸ್ತುತ ಯೋಜನೆ',
  restorePurchase: 'ಖರೀದಿ ಮರುಸ್ಥಾಪಿಸಿ',
  purchaseRestored: 'ಸಕ್ರಿಯ ಚಂದಾದಾರಿಕೆ ಮರುಸ್ಥಾಪಿಸಲಾಯಿತು.',
  noActivePurchaseFound: 'ಸಕ್ರಿಯ ಚಂದಾದಾರಿಕೆ ಕಂಡುಬಂದಿಲ್ಲ.',
  cancelSubscription: 'ಚಂದಾದಾರಿಕೆ ರದ್ದುಗೊಳಿಸಿ',
  cancelConfirmTitle: 'ಪ್ರೊ ಚಂದಾದಾರಿಕೆ ರದ್ದುಗೊಳಿಸುವುದೇ?',
  cancelConfirmBody: 'ನೀವು ಯಾವಾಗ ಬೇಕಾದರೂ ಮತ್ತೆ ಚಂದಾದಾರರಾಗಬಹುದು.',
  keepPlan: 'ಯೋಜನೆ ಇರಿಸಿ',
  confirmCancel: 'ರದ್ದುಗೊಳಿಸಿ',
  subscriptionCanceled: 'ಚಂದಾದಾರಿಕೆ ರದ್ದುಗೊಳಿಸಲಾಗಿದೆ.',
  checkoutTitle: 'ಚಂದಾದಾರಿಕೆ ದೃಢೀಕರಿಸಿ',
  paymentMethodLabel: 'ಪಾವತಿ ವಿಧಾನ',
  demoCheckoutNote: 'ಡೆಮೊ ಚೆಕ್‌ಔಟ್ — ನಿಜವಾದ ಶುಲ್ಕ ಇಲ್ಲ.',
  confirmPurchase: 'ಖರೀದಿ ದೃಢೀಕರಿಸಿ',
  purchaseSuccessTitle: 'ಪ್ರೊಗೆ ಸ್ವಾಗತ!',
  purchaseSuccessBody: 'ನಿಮ್ಮ ರೈನ್‌ವಾಟರ್ ಪ್ರೊ ಚಂದಾದಾರಿಕೆ ಸಕ್ರಿಯವಾಗಿದೆ.',
  transactionIdLabel: 'ವಹಿವಾಟು ಐಡಿ',
  validUntilLabel: 'ಮಾನ್ಯತೆ ದಿನಾಂಕ',
  done: 'ಮುಗಿಯಿತು',
  planActiveMessage: 'ನೀವು ಪ್ರಸ್ತುತ ಈ ಯೋಜನೆಯಲ್ಲಿದ್ದೀರಿ.',
  greetingMorning: 'ಶುಭೋದಯ',
  greetingAfternoon: 'ಶುಭ ಮಧ್ಯಾಹ್ನ',
  greetingEvening: 'ಶುಭ ಸಂಜೆ',
  greetingNight: 'ಮತ್ತೆ ಸ್ವಾಗತ',
  welcomeSubtitle: 'ಇಂದು ಪ್ರತಿ ಮಳೆಹನಿಯನ್ನು ಉಳಿಸಲು ಸಿದ್ಧವೇ?',
  welcomeContinue: 'ಡ್ಯಾಶ್‌ಬೋರ್ಡ್‌ಗೆ ಮುಂದುವರಿಯಿರಿ',
  editProfile: 'ಪ್ರೊಫೈಲ್ ಸಂಪಾದಿಸಿ',
  editProfileSubtitle: 'ನಿಮ್ಮ ಹೆಸರು ಮತ್ತು ಪ್ರೊಫೈಲ್ ಚಿತ್ರವನ್ನು ಬದಲಿಸಿ',
  yourNameLabel: 'ನಿಮ್ಮ ಹೆಸರು',
  yourNameHint: 'ನಿಮ್ಮ ಹೆಸರನ್ನು ನಮೂದಿಸಿ',
  chooseAvatarLabel: 'ಪ್ರೊಫೈಲ್ ಚಿತ್ರ ಆಯ್ಕೆಮಾಡಿ',
  saveProfile: 'ಪ್ರೊಫೈಲ್ ಉಳಿಸಿ',
  statOffline: 'ಆಫ್‌ಲೈನ್',
  statSizing: 'ಸ್ಮಾರ್ಟ್ ಯೋಜನೆ',
  statLanguages: '7 ಭಾಷೆಗಳು',
);

const _esStrings = _LocalizedStrings(
  appTitle: 'Calculadora de Agua de Lluvia',
  appName: 'RainWater',
  navHome: 'Inicio',
  navCalculate: 'Calcular',
  navHistory: 'Historial',
  navGuide: 'Guía',
  skip: 'Omitir',
  next: 'Siguiente',
  getStarted: 'Comenzar',
  slide1Badge: 'CAPTA MEJOR',
  slide1Title: 'Aprovecha Cada\nGota de Lluvia',
  slide1Description:
      'Convierte tu techo en una fuente confiable de agua. Estima la recolección anual usando el área del techo y la lluvia local.',
  slide1Highlight1: 'Área del Techo',
  slide1Highlight2: 'Sin Conexión',
  slide2Badge: 'DISEÑO PRECISO',
  slide2Title: 'Planifica la Capacidad\ndel Tanque',
  slide2Description:
      'Compara coeficientes de techo y tamaños de tanque lado a lado para captar más agua en lluvias intensas.',
  slide2Highlight1: 'Tamaño del Tanque',
  slide2Highlight2: 'Escorrentía',
  slide3Badge: 'IMPACTO SOSTENIBLE',
  slide3Title: 'Sigue tus Ahorros\ny Metas de Agua',
  slide3Description:
      'Guarda tus cálculos anteriores, revisa tu progreso de ahorro y consulta guías prácticas en cualquier momento.',
  slide3Highlight1: 'Historial Guardado',
  slide3Highlight2: 'Guía Práctica',
  slideLabelTemplate: 'Diapositiva {current} de {total}',
  collectionPlanner: 'Planificador de captación',
  readyToPlan: '¿LISTO PARA PLANIFICAR?',
  estimatePotential: 'Estima tu potencial de agua de lluvia',
  startCalculation: 'Iniciar cálculo',
  calculatorTitle: 'Calculadora de lluvia',
  calculatorBody: 'Calculadora',
  historyTitle: 'Historial',
  historyEmpty: 'Sin cálculos guardados',
  guideTitle: 'Guía del agua',
  guideBody: 'Consejos de captación',
  languageLabel: 'Idioma',
  chooseLanguage: 'Elegir idioma',
  chooseLanguageSubtitle: 'Selecciona tu idioma preferido para la app',
  searchLanguageHint: 'Buscar idioma...',
  noLanguagesFound: 'No se encontraron idiomas',
  languageUpdatedPrefix: 'Idioma cambiado a',
  premiumTitle: 'RainWater Pro',
  premiumBannerTitle: 'Mejora a Pro',
  premiumBannerSubtitle: 'Planes mensuales y anuales',
  premiumActiveBadge: 'PRO ACTIVO',
  premiumHeroTitle: 'Desbloquea Todo\nel Potencial',
  premiumHeroSubtitle:
      'Obtén planes ilimitados, reportes PDF/CSV y análisis avanzados de lluvia.',
  monthlyPlan: 'Mensual',
  yearlyPlan: 'Anual',
  perMonth: '/ mes',
  perYear: '/ año',
  billedMonthly: 'Facturación mensual flexible',
  billedYearly: r'$3.33/mes facturado anualmente',
  bestValueSave: 'MEJOR VALOR • AHORRA 33%',
  includedTitle: 'Todo lo incluido en Pro',
  featureUnlimited: 'Cálculos e historial ilimitados',
  featureExport: 'Exportar reportes en PDF y CSV',
  featureAnalytics: 'Análisis avanzado de lluvia y tanques',
  featureMultiRoof: 'Comparación de múltiples techos',
  featureAdFree: 'Sin anuncios y soporte prioritario',
  subscribeNow: 'Suscribirse ahora',
  currentPlan: 'Plan actual',
  restorePurchase: 'Restaurar compra',
  purchaseRestored: 'Suscripción activa restaurada.',
  noActivePurchaseFound: 'No se encontró una suscripción activa.',
  cancelSubscription: 'Cancelar suscripción',
  cancelConfirmTitle: '¿Cancelar suscripción Pro?',
  cancelConfirmBody: 'Puedes volver a suscribirte en cualquier momento.',
  keepPlan: 'Mantener plan',
  confirmCancel: 'Cancelar plan',
  subscriptionCanceled: 'Suscripción cancelada.',
  checkoutTitle: 'Confirmar suscripción',
  paymentMethodLabel: 'Método de pago',
  demoCheckoutNote: 'Pago demo — guardado localmente, sin cargo real.',
  confirmPurchase: 'Confirmar compra',
  purchaseSuccessTitle: '¡Bienvenido a Pro!',
  purchaseSuccessBody: 'Tu suscripción a RainWater Pro está activa.',
  transactionIdLabel: 'ID de transacción',
  validUntilLabel: 'Válido hasta',
  done: 'Listo',
  planActiveMessage: 'Ya tienes este plan activo.',
  greetingMorning: 'Buenos días',
  greetingAfternoon: 'Buenas tardes',
  greetingEvening: 'Buenas noches',
  greetingNight: 'Bienvenido de nuevo',
  welcomeSubtitle: '¿Listo para aprovechar cada gota de lluvia hoy?',
  welcomeContinue: 'Ir al panel principal',
  editProfile: 'Editar perfil',
  editProfileSubtitle: 'Personaliza tu nombre y foto de perfil',
  yourNameLabel: 'Tu nombre',
  yourNameHint: 'Ingresa tu nombre',
  chooseAvatarLabel: 'Elegir foto de perfil',
  saveProfile: 'Guardar perfil',
  statOffline: 'Sin conexión',
  statSizing: 'Diseño preciso',
  statLanguages: '7 idiomas',
);
