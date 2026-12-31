import 'package:material_ui/material_ui.dart';

import '../core/language/language_scope.dart';
import '../widgets/glass_container.dart';
import '../widgets/responsive_page.dart';

class GapCheckerScreen extends StatefulWidget {
  final void Function(int index)? onOpenTab;

  const GapCheckerScreen({super.key, this.onOpenTab});

  @override
  State<GapCheckerScreen> createState() => _GapCheckerScreenState();
}

class _GapCheckerScreenState extends State<GapCheckerScreen> {
  final List<_GapQuestion> _questions = const [
    _GapQuestion(
      id: 'id',
      questionEn: 'Do you have a valid government ID (Aadhaar or Voter ID)?',
      questionTa: 'உங்களிடம் செல்லுபடியாகும் அரசு அடையாள அட்டை (ஆதார்/வாக்காளர் அட்டை) உள்ளதா?',
      recommendationEn: 'Get/Update your government ID proof.',
      recommendationTa: 'உங்கள் அரசு அடையாள ஆவணத்தை பெற/புதுப்பிக்கவும்.',
      relatedService: 'Aadhaar Services',
    ),
    _GapQuestion(
      id: 'pan',
      questionEn: 'Do you have a PAN card?',
      questionTa: 'உங்களிடம் பான் கார்டு உள்ளதா?',
      recommendationEn: 'Apply for a PAN card for tax and finance services.',
      recommendationTa: 'வரி மற்றும் நிதி சேவைகளுக்காக பான் கார்டுக்கு விண்ணப்பிக்கவும்.',
      relatedService: 'PAN Card',
    ),
    _GapQuestion(
      id: 'income',
      questionEn: 'Do you have an income certificate?',
      questionTa: 'உங்களிடம் வருமான சான்றிதழ் உள்ளதா?',
      recommendationEn: 'Apply for an income certificate for welfare schemes.',
      recommendationTa: 'நலத்திட்டங்களுக்காக வருமான சான்றிதழுக்கு விண்ணப்பிக்கவும்.',
      relatedService: 'Income Certificate',
    ),
    _GapQuestion(
      id: 'bank',
      questionEn: 'Do you have an active bank account?',
      questionTa: 'உங்களிடம் செயல்படும் வங்கி கணக்கு உள்ளதா?',
      recommendationEn: 'Open/link a bank account for benefits and payments.',
      recommendationTa: 'நலத்தொகைகள் மற்றும் பணப்பரிமாற்றத்திற்காக வங்கி கணக்கை திறக்க/இணைக்கவும்.',
      relatedService: 'Pension/Finance Services',
    ),
    _GapQuestion(
      id: 'health',
      questionEn: 'Do you have health insurance or scheme coverage?',
      questionTa: 'உங்களுக்கு சுகாதார காப்பீடு அல்லது திட்ட பாதுகாப்பு உள்ளதா?',
      recommendationEn: 'Check eligibility for a health insurance scheme.',
      recommendationTa: 'சுகாதார காப்பீடு திட்டத்திற்கான தகுதியை சரிபார்க்கவும்.',
      relatedService: 'Health Insurance Scheme',
    ),
  ];

  int _step = -1;
  final Map<String, bool?> _answers = {};

  void _start() => setState(() { _step = 0; _answers.clear(); });
  void _answer(bool value) { _answers[_questions[_step].id] = value; setState(() { _step++; }); }
  void _restart() => setState(() { _step = -1; _answers.clear(); });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lang = LanguageScope.watch(context);

    return ResponsivePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(lang.t('gap_checker_title'), style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(lang.t('gap_checker_sub'), style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 24),
          if (_step == -1) _buildIntro(theme, lang),
          if (_step >= 0 && _step < _questions.length) _buildQuestion(theme, lang),
          if (_step >= _questions.length) _buildResults(theme, lang),
        ],
      ),
    );
  }

  Widget _buildIntro(ThemeData theme, dynamic lang) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      GlassContainer(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.fact_check_rounded, size: 44, color: theme.colorScheme.primary),
          const SizedBox(height: 16),
          Text(lang.t('find_your_gaps'), style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(lang.t('gap_intro'), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 20),
          FilledButton.icon(onPressed: _start, icon: const Icon(Icons.play_arrow_rounded), label: Text(lang.t('start_gap_check'))),
        ]),
      ),
      const SizedBox(height: 20),
      Text(lang.t('how_it_works'), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      _StepTile(number: '1', title: lang.t('answer_questions'), body: lang.t('tell_us')),
      const SizedBox(height: 10),
      _StepTile(number: '2', title: lang.t('see_your_gaps'), body: lang.t('get_recommendations')),
      const SizedBox(height: 10),
      _StepTile(number: '3', title: lang.t('take_action'), body: lang.t('use_services_checklist')),
    ]);
  }

  Widget _buildQuestion(ThemeData theme, dynamic lang) {
    final q = _questions[_step];
    final total = _questions.length;
    final current = _step + 1;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      GlassContainer(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text('  / ', style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
            const Spacer(),
            Text('%', style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ]),
          const SizedBox(height: 10),
          ClipRRect(borderRadius: BorderRadius.circular(999), child: LinearProgressIndicator(value: (current - 1) / total, minHeight: 8, backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.10))),
          const SizedBox(height: 20),
          Text(lang.isTamil ? q.questionTa : q.questionEn, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 20),
          Row(children: [
            Expanded(child: FilledButton.icon(onPressed: () => _answer(true), icon: const Icon(Icons.check_circle_outline), label: Text(lang.t('yes')))),
            const SizedBox(width: 12),
            Expanded(child: OutlinedButton.icon(onPressed: () => _answer(false), icon: const Icon(Icons.cancel_outlined), label: Text(lang.t('no')))),
          ]),
        ]),
      ),
      const SizedBox(height: 12),
      TextButton.icon(onPressed: _restart, icon: const Icon(Icons.restart_alt), label: Text(lang.t('start_over'))),
    ]);
  }

  Widget _buildResults(ThemeData theme, dynamic lang) {
    final gaps = _questions.where((q) => _answers[q.id] != true).toList();
    final completed = _questions.length - gaps.length;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      GlassContainer(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(gaps.isEmpty ? Icons.verified_rounded : Icons.warning_amber_rounded, color: gaps.isEmpty ? theme.colorScheme.secondary : theme.colorScheme.primary, size: 32),
            const SizedBox(width: 12),
            Expanded(child: Text(gaps.isEmpty ? lang.t('no_major_gaps') : '${gaps.length} ${lang.isTamil ? "குறைபாடுகள்" : "gap(s) found"}', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800))),
          ]),
          const SizedBox(height: 10),
          Text('${lang.isTamil ? "உங்களிடம் உள்ளது" : "You have"} $completed / ${_questions.length}', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ]),
      ),
      const SizedBox(height: 16),
      if (gaps.isNotEmpty) ...[
        Text(lang.t('recommended_actions'), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        for (final gap in gaps) ...[
          GlassContainer(
            padding: const EdgeInsets.all(16),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.arrow_circle_right_outlined, color: theme.colorScheme.primary),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(lang.isTamil ? gap.recommendationTa : gap.recommendationEn, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(': ', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              ])),
            ]),
          ),
          const SizedBox(height: 10),
        ],
      ] else ...[
        GlassContainer(padding: const EdgeInsets.all(18), child: Text(lang.t('great_job'), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant))),
      ],
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: OutlinedButton.icon(onPressed: _restart, icon: const Icon(Icons.restart_alt), label: Text(lang.t('check_again')))),
        const SizedBox(width: 12),
        Expanded(child: FilledButton.icon(onPressed: () => widget.onOpenTab?.call(1), icon: const Icon(Icons.grid_view_rounded), label: Text(lang.t('view_services')))),
      ]),
      const SizedBox(height: 10),
      SizedBox(width: double.infinity, child: TextButton.icon(onPressed: () => widget.onOpenTab?.call(3), icon: const Icon(Icons.checklist_rounded), label: Text(lang.t('go_to_checklist')))),
    ]);
  }
}

class _GapQuestion {
  final String id;
  final String questionEn;
  final String questionTa;
  final String recommendationEn;
  final String recommendationTa;
  final String relatedService;
  const _GapQuestion({required this.id, required this.questionEn, required this.questionTa, required this.recommendationEn, required this.recommendationTa, required this.relatedService});
}

class _StepTile extends StatelessWidget {
  final String number;
  final String title;
  final String body;
  const _StepTile({required this.number, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      child: Row(children: [
        CircleAvatar(radius: 18, backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.14), child: Text(number, style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700))),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(body, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ])),
      ]),
    );
  }
}
