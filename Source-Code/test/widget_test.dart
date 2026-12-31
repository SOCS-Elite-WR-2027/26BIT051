import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gapora/app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Gapora splash then app shell renders main tabs', (tester) async {
    await tester.pumpWidget(const GaporaApp());

    // Splash screen shows brand.
    expect(find.text('Gapora'), findsWidgets);
    expect(find.text('Citizen Assist'), findsWidgets);

    // Advance past splash delay and settle navigation.
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Services'), findsWidgets);
    expect(find.text('Gap Check'), findsWidgets);
    expect(find.text('Checklist'), findsWidgets);
    expect(find.text('Help'), findsWidgets);
  });
}
