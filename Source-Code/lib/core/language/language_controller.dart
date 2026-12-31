import 'package:material_ui/material_ui.dart';

import 'app_language.dart';

class LanguageController extends ChangeNotifier {
  AppLanguage _language = AppLanguage.en;

  AppLanguage get language => _language;

  bool get isTamil => _language == AppLanguage.ta;

  void setLanguage(AppLanguage language) {
    if (_language == language) return;
    _language = language;
    notifyListeners();
  }

  void toggle() {
    setLanguage(_language == AppLanguage.en ? AppLanguage.ta : AppLanguage.en);
  }

  String t(String key) {
    final map = _strings[key];
    if (map == null) return key;
    return map[_language.code] ?? map['en'] ?? key;
  }
}

const Map<String, Map<String, String>> _strings = {
  'app_name': {'en': 'Gapora', 'ta': 'கேப்போரா'},
  'citizen_assist': {'en': 'Citizen Assist', 'ta': 'குடிமக்கள் உதவி'},
  'welcome_dashboard': {'en': 'Welcome to your citizen dashboard', 'ta': 'உங்கள் குடிமக்கள் டாஷ்போர்டிற்கு வரவேற்கிறோம்'},
  'welcome_subtitle': {
    'en': 'Find government services, check gaps, and manage your documents in one place.',
    'ta': 'அரசு சேவைகளை கண்டறியுங்கள், குறைபாடுகளை சரிபாருங்கள், உங்கள் ஆவணங்களை ஒரே இடத்தில் நிர்வகிக்குங்கள்.'
  },
  'search_services_hint': {'en': 'Search government services...', 'ta': 'அரசு சேவைகளை தேடுங்கள்...'},
  'search': {'en': 'Search', 'ta': 'தேடு'},
  'dashboard': {'en': 'Dashboard', 'ta': 'டாஷ்போர்டு'},
  'service_shortcuts': {'en': 'Service shortcuts', 'ta': 'சேவை குறுக்குவழிகள்'},
  'see_all': {'en': 'See all', 'ta': 'அனைத்தும்'},
  'popular_services': {'en': 'Popular services', 'ta': 'பிரபல சேவைகள்'},
  'find_services': {'en': 'Find services', 'ta': 'சேவைகளை கண்டறி'},
  'browse_all_services': {'en': 'Browse all services', 'ta': 'அனைத்து சேவைகளையும் பார்க்க'},
  'gap_checker': {'en': 'Gap checker', 'ta': 'குறைபாடு சரிபார்ப்பு'},
  'check_what_you_need': {'en': 'Check what you need', 'ta': 'உங்களுக்கு தேவையானதை சரிபார்க்கவும்'},
  'checklist': {'en': 'Checklist', 'ta': 'ஆவண பட்டியல்'},
  'track_documents': {'en': 'Track documents', 'ta': 'ஆவணங்களை கண்காணிக்கவும்'},
  'get_help': {'en': 'Get help', 'ta': 'உதவி பெறுங்கள்'},
  'support_faqs': {'en': 'Support & FAQs', 'ta': 'உதவி & கேள்விகள்'},
  'your_services_simplified': {'en': 'Your services, simplified.', 'ta': 'உங்கள் சேவைகள், எளிமையாக.'},
  'hero_body': {
    'en': 'Search government services, spot missing documents, and stay ready.',
    'ta': 'அரசு சேவைகளை தேடி, குறையும் ஆவணங்களை கண்டறிந்து, தயாராக இருங்கள்.'
  },
  'search_services': {'en': 'Search services', 'ta': 'சேவைகளை தேடு'},
  'services_available': {'en': 'Services available', 'ta': 'கிடைக்கும் சேவைகள்'},
  'checklist_items': {'en': 'Checklist items', 'ta': 'பட்டியல் உருப்படிகள்'},
  'guided_support': {'en': 'Guided support', 'ta': 'வழிகாட்டும் உதவி'},
  'home': {'en': 'Home', 'ta': 'முகப்பு'},
  'services': {'en': 'Services', 'ta': 'சேவைகள்'},
  'gap_check': {'en': 'Gap Check', 'ta': 'குறைபாடு'},
  'help': {'en': 'Help', 'ta': 'உதவி'},
  'explore_services_sub': {'en': 'Search and explore government services.', 'ta': 'அரசு சேவைகளை தேடி ஆராயுங்கள்.'},
  'search_services_example': {'en': 'Search services (e.g. Aadhaar, scholarship, health)', 'ta': 'சேவைகளை தேடுங்கள் (எ.கா. ஆதார், உதவித்தொகை, சுகாதாரம்)'},
  'all': {'en': 'All', 'ta': 'அனைத்தும்'},
  'no_services_found': {'en': 'No services found', 'ta': 'சேவைகள் இல்லை'},
  'try_different': {'en': 'Try a different keyword or category.', 'ta': 'வேறு சொல் அல்லது வகையை முயற்சிக்கவும்.'},
  'how_to_get_started': {'en': 'How to get started', 'ta': 'எப்படி தொடங்குவது'},
  'step1_service': {'en': 'Check eligibility and required documents.', 'ta': 'தகுதி மற்றும் தேவையான ஆவணங்களை சரிபார்க்கவும்.'},
  'step2_service': {'en': 'Use Gap Checker to find missing items.', 'ta': 'குறைபாடு சரிபார்ப்பை பயன்படுத்தி குறைவுகளை கண்டறியவும்.'},
  'step3_service': {'en': 'Track documents in Checklist before applying.', 'ta': 'விண்ணப்பிக்கும் முன் ஆவண பட்டியலில் கண்காணிக்கவும்.'},
  'done': {'en': 'Done', 'ta': 'முடிந்தது'},
  'official_link': {'en': 'Open official website', 'ta': 'அதிகாரப்பூர்வ இணையதளத்தை திறக்க'},
  'gap_checker_title': {'en': 'Gap Checker', 'ta': 'குறைபாடு சரிபார்ப்பு'},
  'gap_checker_sub': {'en': 'Check what services or documents you may be missing.', 'ta': 'உங்களுக்கு குறையும் சேவைகள் அல்லது ஆவணங்களை சரிபார்க்கவும்.'},
  'find_your_gaps': {'en': 'Find your gaps', 'ta': 'உங்கள் குறைபாடுகளை கண்டறியுங்கள்'},
  'gap_intro': {
    'en': 'Answer a few quick questions to see which government services and documents you may still need.',
    'ta': 'உங்களுக்கு இன்னும் தேவையான அரசு சேவைகள் மற்றும் ஆவணங்களை அறிய சில கேள்விகளுக்கு பதிலளிக்கவும்.'
  },
  'start_gap_check': {'en': 'Start gap check', 'ta': 'சரிபார்ப்பை தொடங்கு'},
  'how_it_works': {'en': 'How it works', 'ta': 'இது எப்படி செயல்படும்'},
  'answer_questions': {'en': 'Answer questions', 'ta': 'கேள்விகளுக்கு பதிலளிக்கவும்'},
  'tell_us': {'en': 'Tell us what you already have.', 'ta': 'உங்களிடம் உள்ளவற்றை கூறுங்கள்.'},
  'see_your_gaps': {'en': 'See your gaps', 'ta': 'குறைபாடுகளை காணுங்கள்'},
  'get_recommendations': {'en': 'Get personalized recommendations.', 'ta': 'தனிப்பயன் பரிந்துரைகளை பெறுங்கள்.'},
  'take_action': {'en': 'Take action', 'ta': 'நடவடிக்கை எடுக்கவும்'},
  'use_services_checklist': {'en': 'Use Services and Checklist to get ready.', 'ta': 'சேவைகள் மற்றும் பட்டியலை பயன்படுத்தி தயாராகுங்கள்.'},
  'yes': {'en': 'Yes', 'ta': 'ஆம்'},
  'no': {'en': 'No', 'ta': 'இல்லை'},
  'start_over': {'en': 'Start over', 'ta': 'மீண்டும் தொடங்கு'},
  'recommended_actions': {'en': 'Recommended actions', 'ta': 'பரிந்துரைக்கப்பட்ட நடவடிக்கைகள்'},
  'check_again': {'en': 'Check again', 'ta': 'மீண்டும் சரிபார்'},
  'view_services': {'en': 'View services', 'ta': 'சேவைகளை காண்'},
  'go_to_checklist': {'en': 'Go to checklist', 'ta': 'பட்டியலுக்கு செல்'},
  'no_major_gaps': {'en': 'No major gaps found', 'ta': 'பெரிய குறைபாடுகள் இல்லை'},
  'great_job': {
    'en': 'Great job! You can still explore more services and keep your document checklist updated.',
    'ta': 'சிறப்பு! நீங்கள் மேலும் சேவைகளை ஆராயலாம் மற்றும் ஆவண பட்டியலை புதுப்பிக்கலாம்.'
  },
  'checklist_title': {'en': 'Checklist', 'ta': 'ஆவண பட்டியல்'},
  'checklist_sub': {'en': 'Manage the documents you need for government services.', 'ta': 'அரசு சேவைகளுக்கு தேவையான ஆவணங்களை நிர்வகிக்குங்கள்.'},
  'add_document': {'en': 'Add document', 'ta': 'ஆவணத்தை சேர்க்க'},
  'reset_defaults': {'en': 'Reset to defaults', 'ta': 'இயல்புநிலைக்கு மீட்டமை'},
  'documents_ready': {'en': 'documents ready', 'ta': 'ஆவணங்கள் தயாராக உள்ளன'},
  'help_title': {'en': 'Help', 'ta': 'உதவி'},
  'help_sub': {'en': 'Guidance and support for using Gapora.', 'ta': 'கேப்போராவை பயன்படுத்த வழிகாட்டும் உதவியும்.'},
  'need_assistance': {'en': 'Need assistance?', 'ta': 'உதவி தேவையா?'},
  'need_assistance_body': {
    'en': 'Browse common questions below. More support options can be added in the next prompt.',
    'ta': 'கீழே உள்ள பொதுவான கேள்விகளை பார்க்கவும். மேலும் உதவி விருப்பங்கள் பின்னர் சேர்க்கப்படும்.'
  },
  'faq_title': {'en': 'Frequently asked questions', 'ta': 'அடிக்கடி கேட்கப்படும் கேள்விகள்'},
  'language': {'en': 'Language', 'ta': 'மொழி'},
};
