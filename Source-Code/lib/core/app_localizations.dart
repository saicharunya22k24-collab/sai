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
);
