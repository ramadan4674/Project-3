import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:project_3_api/main.dart' as app;

void main() {
  testWidgets('Loading, retry and display the returned name and email', (
    tester,
  ) async {
    int requests = 0;
    await http.runWithClient(
      () async {
        await tester.pumpWidget(const MaterialApp(home: app.HomePage()));
        await tester.pump();
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        await tester.pumpAndSettle();
        expect(find.text('Try again'), findsOneWidget);
        await tester.tap(find.text('Try again'));
        await tester.pumpAndSettle();
        expect(find.text('Sara'), findsOneWidget);
        expect(find.text('sara@example.com'), findsOneWidget);
        expect(requests, 2);
      },
      () => MockClient((request) async {
        requests++;
        await Future<void>.delayed(const Duration(milliseconds: 200));
        if (requests == 1) return http.Response('', 503);
        return http.Response(
          '[{"name":"Sara","email":"sara@example.com"}]',
          200,
        );
      }),
    );
  });
}
