import 'package:material_ui/material_ui.dart';

import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

class GaporaApp extends StatelessWidget {
  const GaporaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gapora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
