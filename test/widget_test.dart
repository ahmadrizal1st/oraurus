import 'package:flutter_test/flutter_test.dart';
import 'package:oraurus/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oraurus/core/services/storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oraurus/features/blocklist/data/blocklist_provider.dart';

void main() {
  testWidgets('Oraurus App smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final storageService = await StorageService.init();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          storageServiceProvider.overrideWithValue(storageService),
        ],
        child: const OraurusApp(),
      ),
    );

    await tester.pump();

    // Verify main app widget builds
    expect(find.byType(OraurusApp), findsOneWidget);
    expect(find.text('Start Focus Session'), findsOneWidget);
  });
}
