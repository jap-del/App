import 'package:flutter_test/flutter_test.dart';
import 'package:last_train/logic/check_window.dart';

void main() {
  test('저녁 5시부터 새벽 3시 전까지만 자동으로 확인한다', () {
    expect(isAutoCheckTime(DateTime(2026, 11, 24, 16, 59)), isFalse);
    expect(isAutoCheckTime(DateTime(2026, 11, 24, 17, 0)), isTrue);
    expect(isAutoCheckTime(DateTime(2026, 11, 24, 23, 30)), isTrue);
    expect(isAutoCheckTime(DateTime(2026, 11, 25, 2, 59)), isTrue);
    expect(isAutoCheckTime(DateTime(2026, 11, 25, 3, 0)), isFalse);
    expect(isAutoCheckTime(DateTime(2026, 11, 25, 12, 0)), isFalse);
  });
}
