import 'package:flutter_test/flutter_test.dart';

import 'package:gapora/app.dart';

void main() {
  testWidgets('Gapora app shell renders main tabs', (tester) async {
    await tester.pumpWidget(const GaporaApp());

    expect(find.text('Gapora'), findsWidgets);
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Services'), findsWidgets);
    expect(find.text('Gap Check'), findsWidgets);
    expect(find.text('Checklist'), findsWidgets);
    expect(find.text('Help'), findsWidgets);
  });
}
