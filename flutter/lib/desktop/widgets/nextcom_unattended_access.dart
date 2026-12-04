/// Configure this receiving computer only. Credentials stay in the native
/// password store; the UI passes no password through options or preferences.
Future<void> configureNextcomUnattendedAccess({
  required bool enabled,
  required Future<bool> Function() hasPermanentPassword,
  required Future<void> Function(String key, String value) setOption,
  required Future<String> Function(String key) getOption,
}) async {
  if (enabled && !await hasPermanentPassword()) {
    throw StateError('No se confirmó la contraseña permanente.');
  }
  try {
    // Fail closed during changes: require someone at the receiving computer.
    await setOption('approve-mode', 'click');
    await setOption('verification-method',
        enabled ? 'use-permanent-password' : 'use-temporary-password');
    if (enabled) await setOption('approve-mode', 'password');
    if (await getOption('approve-mode') != (enabled ? 'password' : 'click') ||
        await getOption('verification-method') !=
            (enabled ? 'use-permanent-password' : 'use-temporary-password')) {
      throw StateError('El equipo no confirmó la configuración.');
    }
  } catch (_) {
    // A failed write/readback must never leave a partial password-only setup.
    await setOption('approve-mode', 'click');
    rethrow;
  }
}
