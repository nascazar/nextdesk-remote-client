import 'package:flutter/material.dart';

/// Presentation only. Connections, consent and peer history stay in the native engine.
class NextcomControllerPanel extends StatelessWidget {
  const NextcomControllerPanel({super.key, required this.connections, required this.status});
  final Widget connections;
  final Widget status;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: const Color(0xFFF3F7FA),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
        decoration: const BoxDecoration(gradient: LinearGradient(
          colors: [Color(0xFF091E36), Color(0xFF103E59)])),
        child: Wrap(spacing: 26, runSpacing: 14, crossAxisAlignment: WrapCrossAlignment.center, children: [
          const Text('NEXTCOM', style: TextStyle(fontFamily: 'Manrope', fontSize: 28,
            fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: -1)),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Controlador remoto', style: TextStyle(fontFamily: 'Manrope',
              fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
            const SizedBox(height: 5),
            Text('Conexión directa por ID', style: TextStyle(fontFamily: 'Manrope',
              fontSize: 13, color: Colors.white.withOpacity(.78))),
          ]),
        ]),
      ),
      Expanded(child: Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 8), child: connections)),
      Container(padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFDCE5ED)))),
        child: Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 20, runSpacing: 4, children: [
            const Text('El equipo remoto debe autorizar la conexión.',
              style: TextStyle(fontFamily: 'Manrope', fontSize: 12, color: Color(0xFF587186))),
            status,
          ])),
    ]),
  );
}
