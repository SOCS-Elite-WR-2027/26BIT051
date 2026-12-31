import 'package:material_ui/material_ui.dart';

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
      question: 'Do you have a valid government ID (Aadhaar or Voter ID)?',
      recommendation: 'Get/Update your government ID proof.',
      relatedService: 'Aadhaar Services',
    ),
    _GapQuestion(
      id: 'pan',
      question: 'Do you have a PAN card?',
      recommendation: 'Apply for a PAN card for tax and finance services.',
      relatedService: 'PAN Card',
    ),
    _GapQuestion(
      id: 'income',
      question: 'Do you have an income certificate?',
      recommendation: 'Apply for an income certificate for welfare schemes.',
      relatedService: 'Income Certificate',
    ),
    _GapQuestion(
      id: 'bank',
      question: 'Do you have an active bank account?',
      recommendation: 'Open/link a bank account for benefits and payments.',
      relatedService: 'Pension/Finance Services',
    ),
    _GapQuestion(
      id: 'health',
      question: 'Do you have health insurance or scheme coverage?',
      recommendation: 'Check eligibility for a health insurance scheme.',
      relatedService: 'Health Insurance Scheme',
    ),
  ];

  int _step = -1; // -1 intro, 0..n questions, n+1 results
  final Map<String, bool?> _answers = {};

  void _start() {
    setState(() {
      _step = 0;
      _answers.clear();
    });
  }

  void _answer(bool value) {
    final q = _questions[_step];
    _answers[q.id] = value;
    setState(() {
      _step++;
    });
  }

  void _restart() {
    setState(() {
      _step = -1;
      _answers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ResponsivePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gap Checker',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Check what services or documents you may be missing.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          if (_step == -1) _buildIntro(theme),
          if (_step >= 0 && _step < _questions.length) _buildQuestion(theme),
          if (_step >= _questions.length) _buildResults(theme),
        ],
      ),
    );
  }

  Widget _buildIntro(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassContainer(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.fact_check_rounded, size: 44, color: theme.colorScheme.primary),
              const SizedBox(height: 16),
              Text('Find your gaps', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text(
                'Answer a few quick questions to see which government services and documents you may still need.',
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _start,
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Start gap check'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text('How it works', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        const _StepTile(number: '1', title: 'Answer questions', body: 'Tell us what you already have.'),
        const SizedBox(height: 10),
        const _StepTile(number: '2', title: 'See your gaps', body: 'Get personalized recommendations.'),
        const SizedBox(height: 10),
        const _StepTile(number: '3', title: 'Take action', body: 'Use Services and Checklist to get ready.'),
      ],
    );
  }

  Widget _buildQuestion(ThemeData theme) {
    final q = _questions[_step];
    final total = _questions.length;
    final current = _step + 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassContainer(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('Question $current of $total',
                      style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
                  const Spacer(),
                  Text('${((current - 1) / total * 100).round()}%',
                      style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: (current - 1) / total,
                  minHeight: 8,
                  backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.10),
                ),
              ),
              const SizedBox(height: 20),
              Text(q.question, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => _answer(true),
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Yes'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _answer(false),
                      icon: const Icon(Icons.cancel_outlined),
                      label: const Text('No'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        TextButton.icon(
          onPressed: _restart,
          icon: const Icon(Icons.restart_alt),
          label: const Text('Start over'),
        ),
      ],
    );
  }

  Widget _buildResults(ThemeData theme) {
    final gaps = _questions.where((q) => _answers[q.id] != true).toList();
    final completed = _questions.length - gaps.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassContainer(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    gaps.isEmpty ? Icons.verified_rounded : Icons.warning_amber_rounded,
                    color: gaps.isEmpty ? theme.colorScheme.secondary : theme.colorScheme.primary,
                    size: 32,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      gaps.isEmpty ? 'No major gaps found' : '${gaps.length} gap${gaps.length == 1 ? '' : 's'} found',
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'You have $completed of ${_questions.length} key items in place.',
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (gaps.isNotEmpty) ...[
          Text('Recommended actions', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          for (final gap in gaps) ...[
            GlassContainer(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.arrow_circle_right_outlined, color: theme.colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(gap.recommendation, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text('Related: ',
                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ] else ...[
          GlassContainer(
            padding: const EdgeInsets.all(18),
            child: Text(
              'Great job! You can still explore more services and keep your document checklist updated.',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        ],
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _restart,
                icon: const Icon(Icons.restart_alt),
                label: const Text('Check again'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: () => widget.onOpenTab?.call(1),
                icon: const Icon(Icons.grid_view_rounded),
                label: const Text('View services'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: TextButton.icon(
            onPressed: () => widget.onOpenTab?.call(3),
            icon: const Icon(Icons.checklist_rounded),
            label: const Text('Go to checklist'),
          ),
        ),
      ],
    );
  }
}

class _GapQuestion {
  final String id;
  final String question;
  final String recommendation;
  final String relatedService;
  const _GapQuestion({required this.id, required this.question, required this.recommendation, required this.relatedService});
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
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.14),
            child: Text(number, style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(body, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
