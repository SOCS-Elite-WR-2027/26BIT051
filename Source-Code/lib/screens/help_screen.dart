import 'package:material_ui/material_ui.dart';

import '../core/language/language_scope.dart';
import '../widgets/glass_container.dart';
import '../widgets/responsive_page.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lang = LanguageScope.watch(context);

    final faqs = <_Faq>[
      _Faq(
        q: lang.isTamil ? 'கேப்போரா என்றால் என்ன?' : 'What is Gapora?',
        a: lang.isTamil
            ? 'கேப்போரா என்பது அரசு சேவைகளை கண்டறியவும் ஆவணங்களை நிர்வகிக்கவும் உதவும் குடிமக்கள் உதவி செயலி.'
            : 'Gapora is a citizen assist app that helps you find government services and manage the documents you need.',
      ),
      _Faq(
        q: lang.isTamil ? 'குறைபாடு சரிபார்ப்பு எப்படி செயல்படும்?' : 'How does Gap Checker work?',
        a: lang.isTamil
            ? 'சில கேள்விகளுக்கு பதிலளித்தால், உங்களுக்கு குறையும் சேவைகள்/ஆவணங்களை காட்டும்.'
            : 'Gap Checker guides you through a few questions and points out services or documents you may be missing.',
      ),
      _Faq(
        q: lang.isTamil ? 'ஆவணங்களை கண்காணிக்க முடியுமா?' : 'Can I track my documents?',
        a: lang.isTamil
            ? 'ஆம். ஆவண பட்டியல் தாவலில் உங்கள் ஆவணங்களை குறிக்கவும் சேமிக்கவும் முடியும்.'
            : 'Yes. The Checklist tab lets you track required documents and saves your progress locally.',
      ),
    ];

    return ResponsivePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lang.t('help_title'),
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            lang.t('help_sub'),
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          GlassContainer(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.support_agent,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lang.t('need_assistance'),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        lang.t('need_assistance_body'),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            lang.t('faq_title'),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          for (final faq in faqs) ...[
            GlassContainer(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Theme(
                data: theme.copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(horizontal: 12),
                  childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                  title: Text(
                    faq.q,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        faq.a,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _Faq {
  final String q;
  final String a;
  const _Faq({required this.q, required this.a});
}
