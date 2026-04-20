import 'package:flutter_test/flutter_test.dart';
import 'package:travel_budget_app/core/trip_dates.dart';

void main() {
  group('tripDaysRemaining', () {
    final start = DateTime(2026, 4, 15);
    final end = DateTime(2026, 4, 17);

    test('before trip uses full trip length (pacing denominator)', () {
      expect(tripDayCount(start, end), 3);
      expect(tripDaysRemaining(start, end, DateTime(2026, 4, 10)), 3);
    });

    test('first day of trip', () {
      expect(tripDaysRemaining(start, end, DateTime(2026, 4, 15)), 3);
    });

    test('middle day', () {
      expect(tripDaysRemaining(start, end, DateTime(2026, 4, 16)), 2);
    });

    test('last day', () {
      expect(tripDaysRemaining(start, end, DateTime(2026, 4, 17)), 1);
    });

    test('after trip', () {
      expect(tripDaysRemaining(start, end, DateTime(2026, 4, 18)), 0);
    });
  });
}
