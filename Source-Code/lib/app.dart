import 'package:material_ui/material_ui.dart';

import 'core/language/language_controller.dart';
import 'core/language/language_scope.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

class GaporaApp extends StatefulWidget {
  const GaporaApp({super.key});

  @override
  State<GaporaApp> createState() => _GaporaAppState();
}

class _GaporaAppState extends State<GaporaApp> {
  final LanguageController _language = LanguageController();

  @override
  void dispose() {
    _language.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LanguageScope(
      controller: _language,
      child: AnimatedBuilder(
        animation: _language,
        builder: (context, _) {
          return MaterialApp(
            title: 'Gapora',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: ThemeMode.system,
            initialRoute: AppRoutes.splash,
            onGenerateRoute: AppRoutes.onGenerateRoute,
          );
        },
      ),
    );
  }
}
