import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/utils/portfolio_actions.dart';

void main() {
  test('only web and contact destinations can be launched', () {
    final base = Uri.parse('https://nabinstha2.github.io/');
    for (final url in [
      'javascript:void(0)',
      'data:text/plain,hello',
      '//example.org',
      'https://name@example.org',
      'http://example.org',
    ]) {
      expect(
        PortfolioActions.allowsDestination(Uri.parse(url), base: base),
        isFalse,
      );
    }
    for (final url in [
      'https://example.org',
      'mailto:person@example.org',
      'tel:+61200000000',
    ]) {
      expect(
        PortfolioActions.allowsDestination(Uri.parse(url), base: base),
        isTrue,
      );
    }
  });
}
