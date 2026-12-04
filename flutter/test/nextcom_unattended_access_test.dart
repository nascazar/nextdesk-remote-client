import 'package:flutter_test/flutter_test.dart';
import '../lib/desktop/widgets/nextcom_unattended_access.dart';

void main() {
  test('No unattended access without an acknowledged permanent password', () async {
    final writes = <String>[];
    await expectLater(configureNextcomUnattendedAccess(enabled: true,
      hasPermanentPassword: () async => false,
      setOption: (key, value) async { writes.add('$key=$value'); },
      getOption: (_) async => ''), throwsStateError);
    expect(writes, isEmpty);
  });
  test('Enable, reload policy and disable return to click approval', () async {
    final options = <String, String>{};
    Future<void> configure(bool enabled) => configureNextcomUnattendedAccess(
      enabled: enabled, hasPermanentPassword: () async => true,
      setOption: (key, value) async { options[key] = value; },
      getOption: (key) async => options[key] ?? '');
    await configure(true);
    expect(options, {'approve-mode': 'password', 'verification-method': 'use-permanent-password'});
    await configure(false);
    expect(options, {'approve-mode': 'click', 'verification-method': 'use-temporary-password'});
  });
  test('Rejected native configuration fails closed instead of reporting enabled', () async {
    final options = <String, String>{};
    await expectLater(configureNextcomUnattendedAccess(enabled: true,
      hasPermanentPassword: () async => true,
      setOption: (key, value) async { if (value != 'use-permanent-password') options[key] = value; },
      getOption: (key) async => options[key] ?? ''), throwsStateError);
    expect(options['approve-mode'], 'click');
  });
  test('A native write error restores attended approval', () async {
    final options = <String, String>{};
    await expectLater(configureNextcomUnattendedAccess(enabled: true,
      hasPermanentPassword: () async => true,
      setOption: (key, value) async {
        if (value == 'password') throw StateError('Native write rejected');
        options[key] = value;
      }, getOption: (key) async => options[key] ?? ''), throwsStateError);
    expect(options['approve-mode'], 'click');
  });
}
