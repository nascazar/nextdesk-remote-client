import 'package:flutter/material.dart';

/// First-use disclosure. Native networking also enforces this persisted choice.
class NextDeskPrivacyGate extends StatefulWidget {
  const NextDeskPrivacyGate({super.key, required this.readConsent,
    required this.writeConsent, required this.child});

  final Future<String> Function() readConsent;
  final Future<void> Function(String) writeConsent;
  final Widget child;
  static const consentKey = 'nextdesk-network-consent-v1';
  static const policy = '''NextDesk Remote · Privacidad y cambios en el equipo

Desarrollado por Nextcom de Costa Rica S.A., basado en RustDesk (AGPL-3.0).

Al habilitar las conexiones, este equipo utiliza los servidores de identificación y retransmisión de Nextcom, preconfigurados en 164.68.96.241. El receptor se registra y mantiene su disponibilidad incluso sin una sesión activa. Estos servicios reciben el ID, la dirección IP, claves públicas y datos técnicos de conexión. Las sesiones intentan conexión directa; si no es posible, utilizan retransmisión.

Durante una sesión, el técnico autorizado puede ver la pantalla y, según los permisos habilitados, controlar teclado y ratón, usar portapapeles, audio o transferir archivos. No comparta contraseñas con personas no autorizadas. Pueden existir registros técnicos locales y del servidor; no prometemos ausencia de registros ni eliminación inmediata.

El acceso desatendido es opcional: requiere configurar una contraseña permanente en el equipo receptor. Permite conexiones sin aceptación local, incluso tras reiniciar si instala el servicio. La instalación solicita privilegios y agrega un servicio de Windows y opciones de inicio. Puede desactivar el acceso desatendido y desinstalar desde Aplicaciones de Windows.

Puede dejar las conexiones deshabilitadas. Esta elección no borra sus equipos guardados ni contraseñas. Al retirar el consentimiento se bloquean nuevas conexiones y la recepción; finalice también cualquier sesión saliente que ya esté abierta.

Política completa, licencias y código fuente: https://github.com/nascazar/nextdesk-remote-client/blob/codex/signpath-candidate/docs/PRIVACY.md. Esta edición candidata todavía no está aprobada ni firmada por SignPath Foundation.''';

  @override
  State<NextDeskPrivacyGate> createState() => _NextDeskPrivacyGateState();
}

class _NextDeskPrivacyGateState extends State<NextDeskPrivacyGate> {
  bool? _enabled;
  bool _review = false;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final value = await widget.readConsent();
      if (mounted) setState(() => _enabled = value == 'accepted');
    } catch (_) {
      if (mounted) setState(() {
        _enabled = false;
        _error = 'No se pudo comprobar la configuración. Las conexiones siguen deshabilitadas.';
      });
    }
  }

  Future<void> _save(bool enabled) async {
    setState(() { _busy = true; _error = null; });
    try {
      await widget.writeConsent(enabled ? 'accepted' : 'declined');
      final stored = await widget.readConsent();
      if (stored != (enabled ? 'accepted' : 'declined')) {
        throw StateError('Configuration not confirmed');
      }
      if (mounted) setState(() { _enabled = enabled; _review = false; });
    } catch (_) {
      if (mounted) setState(() => _error = 'No se pudo guardar la elección. Intente nuevamente.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_enabled == null) return const Center(child: CircularProgressIndicator());
    if (_enabled == true && !_review) {
      return Column(children: [
        Expanded(child: widget.child),
        TextButton.icon(onPressed: () => setState(() => _review = true),
          icon: const Icon(Icons.privacy_tip_outlined, size: 16),
          label: const Text('Privacidad y conexiones')),
      ]);
    }
    return Material(color: const Color(0xfff3f7fa), child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('Privacidad y conexiones', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Expanded(child: SingleChildScrollView(child: SelectableText(NextDeskPrivacyGate.policy))),
        if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red)),
        const SizedBox(height: 12),
        Wrap(spacing: 12, runSpacing: 8, alignment: WrapAlignment.end, children: [
          if (_enabled == true) TextButton(onPressed: _busy ? null : () => setState(() => _review = false), child: const Text('Volver')),
          OutlinedButton(onPressed: _busy ? null : () => _save(false), child: const Text('Deshabilitar conexiones')),
          ElevatedButton(onPressed: _busy ? null : () => _save(true), child: Text(_busy ? 'Guardando…' : 'Aceptar y habilitar conexiones')),
        ]),
      ]),
    ));
  }
}
