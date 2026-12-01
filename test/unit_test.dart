import 'package:flutter_test/flutter_test.dart';
import 'package:scrap_price_app/services/slot_policy.dart';
import 'package:scrap_price_app/services/price_repository.dart';

void main() {
  group('SlotPolicy Tests', () {
    test('slotStart returns correct boundary for hour >= 17', () {
      final now = DateTime(2026, 11, 29, 18, 30);
      final start = SlotPolicy.slotStart(now);
      expect(start, DateTime(2026, 11, 29, 17, 0));
    });

    test('slotStart returns correct boundary for 13 <= hour < 17', () {
      final now = DateTime(2026, 11, 29, 14, 15);
      final start = SlotPolicy.slotStart(now);
      expect(start, DateTime(2026, 11, 29, 13, 0));
    });

    test('slotStart returns correct boundary for 9 <= hour < 13', () {
      final now = DateTime(2026, 11, 29, 10, 0);
      final start = SlotPolicy.slotStart(now);
      expect(start, DateTime(2026, 11, 29, 9, 0));
    });

    test('slotStart returns previous day 17:00 for hour < 9', () {
      final now = DateTime(2026, 11, 29, 7, 45);
      final start = SlotPolicy.slotStart(now);
      expect(start, DateTime(2026, 11, 28, 17, 0));
    });

    test('needsFetch returns true if lastFetchAt is null', () {
      final now = DateTime(2026, 11, 29, 10, 0);
      expect(SlotPolicy.needsFetch(now, null), true);
    });

    test('needsFetch returns false if fetched in same slot', () {
      final now = DateTime(2026, 11, 29, 10, 30);
      final lastFetch = DateTime(2026, 11, 29, 9, 15);
      expect(SlotPolicy.needsFetch(now, lastFetch), false);
    });

    test('needsFetch returns true if last fetch was in previous slot', () {
      final now = DateTime(2026, 11, 29, 13, 30);
      final lastFetch = DateTime(2026, 11, 29, 10, 0);
      expect(SlotPolicy.needsFetch(now, lastFetch), true);
    });

    test('canManualRefresh enforces 30 minute cooldown', () {
      final now = DateTime(2026, 11, 29, 10, 30);
      final recent = DateTime(2026, 11, 29, 10, 15);
      final old = DateTime(2026, 11, 29, 9, 55);

      expect(SlotPolicy.canManualRefresh(now, recent), false);
      expect(SlotPolicy.canManualRefresh(now, old), true);
    });
  });

  group('Subscription Calculation Tests', () {
    test('calculateNewExpiry clamps to month end (Jan 31 + 1 month -> Feb 28)', () {
      final now = DateTime(2026, 1, 31, 10, 0);
      final newExpiry = PriceRepository.calculateNewExpiry(
        currentExpiresAt: null,
        duration: const Duration(days: 30),
        nowOverride: now,
      );
      expect(newExpiry.year, 2026);
      expect(newExpiry.month, 2);
      expect(newExpiry.day, 28);
    });

    test('calculateNewExpiry extends active subscription from current expiry date', () {
      final now = DateTime(2026, 11, 10, 10, 0);
      final currentExpiry = DateTime(2026, 11, 20, 10, 0);
      final newExpiry = PriceRepository.calculateNewExpiry(
        currentExpiresAt: currentExpiry,
        duration: const Duration(days: 365),
        nowOverride: now,
      );
      expect(newExpiry.year, 2027);
      expect(newExpiry.month, 11);
      expect(newExpiry.day, 20);
    });
  });
}
