import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/price_item.dart';

class CacheService {
  static const String keyUid = 'cache_uid';
  static const String keyItems = 'cache_items_json';
  static const String keyUpdatedAt = 'cache_updated_at';
  static const String keyLastFetchAt = 'cache_last_fetch_at';
  static const String keyLastManualRefreshAt = 'cache_last_manual_refresh_at';
  static const String keyExpiresAt = 'cache_expires_at';

  final SharedPreferences _prefs;

  CacheService(this._prefs);

  static Future<CacheService> getInstance() async {
    final prefs = await SharedPreferences.getInstance();
    return CacheService(prefs);
  }

  Future<void> savePriceCache({
    required String uid,
    required List<PriceItem> items,
    DateTime? updatedAt,
    DateTime? expiresAt,
  }) async {
    final itemsJson = jsonEncode(items.map((e) => e.toMap()).toList());
    final now = DateTime.now();

    await _prefs.setString(keyUid, uid);
    await _prefs.setString(keyItems, itemsJson);
    await _prefs.setString(keyLastFetchAt, now.toIso8601String());
    if (updatedAt != null) {
      await _prefs.setString(keyUpdatedAt, updatedAt.toIso8601String());
    }
    if (expiresAt != null) {
      await _prefs.setString(keyExpiresAt, expiresAt.toIso8601String());
    }
  }

  List<PriceItem>? getCachedItems() {
    final jsonStr = _prefs.getString(keyItems);
    if (jsonStr == null || jsonStr.isEmpty) return null;
    try {
      final List rawList = jsonDecode(jsonStr);
      return rawList.map((e) => PriceItem.fromMap(Map<String, dynamic>.from(e))).toList();
    } catch (_) {
      return null;
    }
  }

  String? getCachedUid() => _prefs.getString(keyUid);

  DateTime? getLastFetchAt() {
    final val = _prefs.getString(keyLastFetchAt);
    return val != null ? DateTime.tryParse(val) : null;
  }

  DateTime? getLastManualRefreshAt() {
    final val = _prefs.getString(keyLastManualRefreshAt);
    return val != null ? DateTime.tryParse(val) : null;
  }

  Future<void> saveLastManualRefreshAt(DateTime now) async {
    await _prefs.setString(keyLastManualRefreshAt, now.toIso8601String());
  }

  DateTime? getExpiresAt() {
    final val = _prefs.getString(keyExpiresAt);
    return val != null ? DateTime.tryParse(val) : null;
  }

  DateTime? getUpdatedAt() {
    final val = _prefs.getString(keyUpdatedAt);
    return val != null ? DateTime.tryParse(val) : null;
  }

  Future<void> clearCache() async {
    await _prefs.remove(keyUid);
    await _prefs.remove(keyItems);
    await _prefs.remove(keyUpdatedAt);
    await _prefs.remove(keyLastFetchAt);
    await _prefs.remove(keyExpiresAt);
    await _prefs.remove(keyLastManualRefreshAt);
  }
}
