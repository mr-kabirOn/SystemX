import 'package:flutter_test/flutter_test.dart';
import 'package:systemx/features/settings/settings_screen.dart';
import 'package:systemx/platform/platform.dart';

import 'fakes.dart';

void main() {
  test('feedback email carries the phone, Android and app version', () async {
    final url = feedbackMailto(
      id: DeviceIdentity(
        manufacturer: 'Samsung',
        brand: 'Samsung',
        model: 'SM-G998U',
        marketName: 'Galaxy S21 Ultra',
        codename: 'p3q',
        product: 'p3qsqw',
        board: 'lahaina',
        hardware: 'qcom',
        isTablet: false,
        oemSkin: 'One UI 7.0',
      ),
      system: await FakeDeviceApi().system(),
      appVersion: '1.0.0 (4)',
    );
    final uri = Uri.parse(url);
    expect(uri.scheme, 'mailto');
    expect(uri.path, 'mrsheikh.dev@gmail.com');
    expect(uri.queryParameters['subject'], 'SystemX feedback');
    final body = uri.queryParameters['body']!;
    expect(body, startsWith('\n\n---\n'));
    expect(body, contains('Phone: Galaxy S21 Ultra (SM-G998U)'));
    expect(body, contains('Android: 16 (One UI 7.0)'));
    expect(body, contains('SystemX: 1.0.0 (4)'));
  });

  test('feedback email still opens when the phone details are missing', () {
    final body = Uri.parse(feedbackMailto()).queryParameters['body']!;
    expect(body, '\n\n---');
  });
}
