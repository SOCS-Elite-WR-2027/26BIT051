import 'package:material_ui/material_ui.dart';

class ServiceItem {
  final String id;
  final String title;
  final String description;
  final String category;
  final IconData icon;
  final List<String> keywords;

  const ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    this.keywords = const [],
  });
}

class ServiceCatalog {
  static const List<ServiceItem> all = [
    ServiceItem(
      id: 'aadhaar',
      title: 'Aadhaar Services',
      description: 'Update details, download Aadhaar, and check status.',
      category: 'Identity & IDs',
      icon: Icons.badge_outlined,
      keywords: ['id', 'identity', 'aadhaar', 'uid'],
    ),
    ServiceItem(
      id: 'pan',
      title: 'PAN Card',
      description: 'Apply for PAN, update details, or track application.',
      category: 'Identity & IDs',
      icon: Icons.credit_card_outlined,
      keywords: ['pan', 'tax id', 'identity'],
    ),
    ServiceItem(
      id: 'passport',
      title: 'Passport Services',
      description: 'Apply for passport, renewal, and appointment info.',
      category: 'Identity & IDs',
      icon: Icons.travel_explore_outlined,
      keywords: ['passport', 'travel', 'identity'],
    ),
    ServiceItem(
      id: 'health-insurance',
      title: 'Health Insurance Scheme',
      description: 'Check eligibility and apply for health coverage support.',
      category: 'Health & Welfare',
      icon: Icons.health_and_safety_outlined,
      keywords: ['health', 'insurance', 'medical', 'welfare'],
    ),
    ServiceItem(
      id: 'ration-card',
      title: 'Ration Card',
      description: 'Apply, update, or check ration card service details.',
      category: 'Health & Welfare',
      icon: Icons.local_grocery_store_outlined,
      keywords: ['ration', 'food', 'family', 'subsidy'],
    ),
    ServiceItem(
      id: 'scholarship',
      title: 'Student Scholarship',
      description: 'Find scholarships and track application requirements.',
      category: 'Education',
      icon: Icons.school_outlined,
      keywords: ['scholarship', 'student', 'education', 'fees'],
    ),
    ServiceItem(
      id: 'birth-certificate',
      title: 'Birth Certificate',
      description: 'Apply for birth certificate or request corrections.',
      category: 'Certificates',
      icon: Icons.description_outlined,
      keywords: ['birth', 'certificate', 'child'],
    ),
    ServiceItem(
      id: 'income-certificate',
      title: 'Income Certificate',
      description: 'Get income certificate for schemes and applications.',
      category: 'Certificates',
      icon: Icons.receipt_long_outlined,
      keywords: ['income', 'certificate', 'proof'],
    ),
    ServiceItem(
      id: 'housing',
      title: 'Housing Assistance',
      description: 'Explore housing schemes and application guidance.',
      category: 'Housing & Utilities',
      icon: Icons.home_work_outlined,
      keywords: ['housing', 'home', 'scheme'],
    ),
    ServiceItem(
      id: 'electricity',
      title: 'Electricity & Utility Services',
      description: 'Bill support, new connection, and utility help.',
      category: 'Housing & Utilities',
      icon: Icons.bolt_outlined,
      keywords: ['electricity', 'utility', 'bill', 'water'],
    ),
    ServiceItem(
      id: 'job-portal',
      title: 'Job & Skill Programs',
      description: 'Discover employment and skill development programs.',
      category: 'Jobs & Skills',
      icon: Icons.work_outline,
      keywords: ['job', 'employment', 'skill', 'training'],
    ),
    ServiceItem(
      id: 'pension',
      title: 'Pension Services',
      description: 'Check pension schemes and application steps.',
      category: 'Taxes & Finance',
      icon: Icons.account_balance_outlined,
      keywords: ['pension', 'senior', 'finance'],
    ),
  ];

  static List<String> get categories {
    final set = <String>{};
    for (final item in all) {
      set.add(item.category);
    }
    return set.toList();
  }
}
