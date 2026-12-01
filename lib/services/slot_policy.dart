class SlotPolicy {
  /// Returns the start time of the current slot based on India Time / local hour.
  /// Slot boundaries: 9:00, 13:00, 17:00.
  /// Before 9:00 AM, the active slot boundary is 17:00 of the previous day.
  static DateTime slotStart(DateTime now) {
    DateTime at(int h) => DateTime(now.year, now.month, now.day, h);
    if (now.hour >= 17) return at(17);
    if (now.hour >= 13) return at(13);
    if (now.hour >= 9) return at(9);
    return DateTime(now.year, now.month, now.day - 1, 17);
  }

  /// Determines if a server fetch is required based on last fetch timestamp.
  static bool needsFetch(DateTime now, DateTime? lastFetchAt) {
    if (lastFetchAt == null) return true;
    if (now.isBefore(lastFetchAt)) return true; // Phone clock set backwards
    return lastFetchAt.isBefore(slotStart(now));
  }

  /// Throttles manual refresh button to once every 30 minutes.
  static bool canManualRefresh(DateTime now, DateTime? lastManualRefreshAt) {
    if (lastManualRefreshAt == null) return true;
    if (now.isBefore(lastManualRefreshAt)) return true;
    return now.difference(lastManualRefreshAt).inMinutes >= 30;
  }
}
