import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/desktop/widgets/nextcom_controller_panel.dart';

void main() {
  testWidgets('Controller shows direct connection and history without a case form', (tester) async {
    tester.view.devicePixelRatio = 1;
    final semantics = tester.ensureSemantics();
    addTearDown(semantics.dispose);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    var connects = 0;
    await (FontLoader('Manrope')
      ..addFont(rootBundle.load('assets/Manrope-Regular.ttf'))
      ..addFont(rootBundle.load('assets/Manrope-Semibold.ttf'))
      ..addFont(rootBundle.load('assets/Manrope-Bold.ttf'))).load();
    for (final size in [const Size(1100, 760), const Size(720, 580), const Size(420, 640)]) {
      tester.view.physicalSize = size;
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: RepaintBoundary(
        key: const ValueKey('controller-capture'),
        child: NextcomControllerPanel(
          status: const Text('Solo conexiones salientes'),
          connections: Column(children: [
            const SizedBox(height: 20),
            NextcomConnectionHeader(connection: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(children: [
                const TextField(decoration: InputDecoration(labelText: 'ID del equipo remoto')),
                ElevatedButton(onPressed: () => connects++, child: const Text('Conectar')),
              ]),
            )),
            const Text('Recientes · Favoritos'),
          ]),
        ),
      ))));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('NextDesk'), findsOneWidget);
      expect(find.text('Desarrollado por\nNextcom de Costa Rica'), findsOneWidget);
      expect(find.text('Controlador remoto'), findsOneWidget);
      expect(find.text('Acceso desatendido'), findsOneWidget);
      if (size.width < 780) {
        await tester.tap(find.text('Acceso desatendido'));
        await tester.pumpAndSettle();
        expect(find.text('Configurar acceso desatendido'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.text('Cerrar'));
        await tester.pumpAndSettle();
      }
      expect(find.textContaining('caso'), findsNothing);
      await tester.tap(find.text('Conectar'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      if (size.width == 1100) {
        await tester.runAsync(() async {
        final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('controller-capture')));
        final image = await boundary.toImage();
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        final folder = Directory('test-output')..createSync(recursive: true);
        File('${folder.path}/nextcom-controller.png').writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
        });
      }
    }
    expect(connects, 3);
  });
}
