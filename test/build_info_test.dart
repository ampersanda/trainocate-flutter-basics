import 'package:flutter_test/flutter_test.dart';
import 'package:teaching/shared/build_info.dart';

void main() {
  test('a commit sha is cut to seven characters', () {
    expect(shortSha('c5c20fa1b2d3e4f5a6b7c8d9e0f1a2b3c4d5e6f7'), 'c5c20fa');
  });

  test('local stays local', () {
    expect(shortSha('local'), 'local');
  });

  test('flutter test passes no GIT_SHA, so the build is local', () {
    expect(buildId, 'local');
  });
}
