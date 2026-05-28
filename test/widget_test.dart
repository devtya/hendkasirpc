import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:hendkasirpc/app/app.dart';
import 'package:hendkasirpc/core/config/supabase_config.dart';
import 'package:hendkasirpc/core/di/injection.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await Supabase.initialize(
      url: SupabaseConfig.url,
      anonKey: SupabaseConfig.anonKey,
    );
    await initDependencies();
  });

  testWidgets('App can be instantiated', (WidgetTester tester) async {
    await tester.pumpWidget(const HendKasirApp());
    await tester.pump();
    expect(find.byType(HendKasirApp), findsOneWidget);
  });
}
