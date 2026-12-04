import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
          Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            SvgPicture.asset('assets/nextdesk-wordmark-white.svg',
              width: 180, height: 35, semanticsLabel: 'NextDesk'),
            const SizedBox(height: 7),
            const Text('Desarrollado por\nNextcom de Costa Rica',
              style: TextStyle(fontFamily: 'Manrope', fontSize: 11,
                height: 1.3, color: Color(0xFFBED3E2))),
          ]),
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
            const Text('Acceso autorizado por el equipo o por su contraseña permanente.',
              style: TextStyle(fontFamily: 'Manrope', fontSize: 12, color: Color(0xFF587186))),
            status,
          ])),
    ]),
  );
}

/// Uses the real connection controls supplied by ConnectionPage. Instructions
/// never change settings on an unrelated remote computer.
class NextcomConnectionHeader extends StatelessWidget {
  const NextcomConnectionHeader({super.key, required this.connection});
  final Widget connection;

  Widget guide(BuildContext context, {bool compact = false}) {
    const content = Padding(
      padding: EdgeInsets.fromLTRB(18, 0, 18, 16),
      child: Text(
        '1. En el equipo remoto, abrí «Configurar acceso desatendido».\n\n'
        '2. Habilitá el acceso y definí su contraseña permanente.\n\n'
        '3. Conectate desde aquí, marcá «Recordar contraseña» y agregá el equipo a Favoritos.',
        style: TextStyle(fontFamily: 'Manrope', fontSize: 13, color: Color(0xFF587186), height: 1.4)),
    );
    return Container(
      decoration: BoxDecoration(color: Colors.white,
        border: Border.all(color: const Color(0xFFDCE5ED)),
        borderRadius: BorderRadius.circular(13)),
      child: compact ? ListTile(
        leading: const Icon(Icons.lock_clock_outlined, color: Color(0xFF0061AD)),
        title: const Text('Acceso desatendido', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => showDialog<void>(context: context, builder: (dialogContext) => AlertDialog(
          title: const Text('Configurar acceso desatendido'),
          content: const SingleChildScrollView(child: content),
          actions: [TextButton(onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cerrar'))],
        )),
      ) : const Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        ListTile(leading: Icon(Icons.lock_clock_outlined, color: Color(0xFF0061AD)),
          title: Text('Acceso desatendido', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w600))),
        content,
      ]),
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    if (constraints.maxWidth < 740) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        connection, const SizedBox(height: 12), guide(context, compact: true),
      ]);
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(flex: 5, child: connection),
      const SizedBox(width: 18),
      Expanded(flex: 5, child: guide(context)),
    ]);
  });
}
