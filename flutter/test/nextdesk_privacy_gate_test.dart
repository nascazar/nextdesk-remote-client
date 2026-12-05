import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/desktop/widgets/nextdesk_privacy_gate.dart';

void main() {
  testWidgets('No default consent; explicit acceptance survives reload and can be withdrawn', (tester) async {
    String stored = '';
    Widget app() => MaterialApp(home: Scaffold(body: NextDeskPrivacyGate(
      readConsent: () async => stored,
      writeConsent: (v) async { stored = v; },
      child: const Text('ID y acceso desatendido'),
    )));
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.text('ID y acceso desatendido'), findsNothing);
    expect(stored, isEmpty);
    await tester.tap(find.text('Aceptar y habilitar conexiones'));
    await tester.pumpAndSettle();
    expect(stored, 'accepted');
    expect(find.text('ID y acceso desatendido'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.text('ID y acceso desatendido'), findsOneWidget);
    await tester.tap(find.text('Privacidad y conexiones'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Deshabilitar conexiones'));
    await tester.pumpAndSettle();
    expect(stored, 'declined');
    expect(find.text('ID y acceso desatendido'), findsNothing);
  });

  testWidgets('Rejected consent write does not expose connection controls', (tester) async {
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: NextDeskPrivacyGate(
      readConsent: () async => '', writeConsent: (_) async {},
      child: const Text('Connect'),
    ))));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Aceptar y habilitar conexiones'));
    await tester.pumpAndSettle();
    expect(find.text('Connect'), findsNothing);
    expect(find.textContaining('No se pudo guardar'), findsOneWidget);
  });
}
