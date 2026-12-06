import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/price_item.dart';
import '../models/user_document.dart';
import 'cache_service.dart';
import 'slot_policy.dart';

class PriceRepositoryResult {
  final List<PriceItem> items;
  final DateTime? updatedAt;
  final DateTime? expiresAt;
  final bool isSubscribed;
  final bool fromCache;
  final String? errorMessage;

  PriceRepositoryResult({
    required this.items,
    this.updatedAt,
    this.expiresAt,
    required this.isSubscribed,
    required this.fromCache,
    this.errorMessage,
  });
}

class PriceRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<bool> checkIsAdmin(String uid) async {
    try {
      final doc = await _db.collection('admins').doc(uid).get();
      print('DEBUG checkIsAdmin UID: $uid | doc.exists: ${doc.exists}');
      return doc.exists;
    } catch (e) {
      print('DEBUG checkIsAdmin Error: $e');
      return false;
    }
  }

  Future<UserDocument?> getUserDocument(String uid) async {
    try {
      final doc = await _db.collection('users').doc(uid).get();
      if (!doc.exists || doc.data() == null) return null;
      return UserDocument.fromMap(uid, doc.data()!);
    } catch (e) {
      print('DEBUG getUserDocument Error: $e');
      return null;
    }
  }

  Future<PriceRepositoryResult> fetchUserPrices({
    required String uid,
    required CacheService cacheService,
    bool forceServer = false,
  }) async {
    final now = DateTime.now();

    // Clear cache if UID changed
    final cachedUid = cacheService.getCachedUid();
    if (cachedUid != null && cachedUid != uid) {
      await cacheService.clearCache();
    }

    // Step 1: Get User document from Server
    UserDocument? userDoc;
    try {
      userDoc = await getUserDocument(uid);
    } catch (e) {
      // Offline fallback if cache available and fetched within 24h
      final cachedItems = cacheService.getCachedItems();
      final lastFetch = cacheService.getLastFetchAt();
      final expiresAt = cacheService.getExpiresAt();

      final isWithin24h = lastFetch != null && now.difference(lastFetch).inHours < 24;
      final isNotExpired = expiresAt != null && expiresAt.isAfter(now);

      if (cachedItems != null && isWithin24h && isNotExpired) {
        return PriceRepositoryResult(
          items: cachedItems,
          updatedAt: cacheService.getUpdatedAt(),
          expiresAt: expiresAt,
          isSubscribed: true,
          fromCache: true,
          errorMessage: 'Offline mode: Showing cached prices.',
        );
      } else {
        return PriceRepositoryResult(
          items: [],
          isSubscribed: false,
          fromCache: false,
          errorMessage: 'Network error. Please check your connection.',
        );
      }
    }

    if (userDoc == null || !userDoc.isSubscribed(now)) {
      await cacheService.clearCache();
      return PriceRepositoryResult(
        items: [],
        expiresAt: userDoc?.expiresAt,
        isSubscribed: false,
        fromCache: false,
      );
    }

    // Step 2: Check cache validity
    final lastFetch = cacheService.getLastFetchAt();
    final cachedItems = cacheService.getCachedItems();

    if (!forceServer && cachedItems != null && !SlotPolicy.needsFetch(now, lastFetch)) {
      return PriceRepositoryResult(
        items: cachedItems,
        updatedAt: cacheService.getUpdatedAt(),
        expiresAt: userDoc.expiresAt,
        isSubscribed: true,
        fromCache: true,
      );
    }

    // Step 3: Fetch fresh prices from Server
    try {
      final priceDoc = await _db
          .collection('prices')
          .doc('today')
          .get();

      if (!priceDoc.exists || priceDoc.data() == null) {
        return PriceRepositoryResult(
          items: [],
          expiresAt: userDoc.expiresAt,
          isSubscribed: true,
          fromCache: false,
          errorMessage: 'No prices available today.',
        );
      }

      final data = priceDoc.data()!;
      final rawItems = data['items'] as List? ?? [];
      final items = rawItems
          .map((e) => PriceItem.fromMap(Map<String, dynamic>.from(e)))
          .toList();

      DateTime? updatedAt;
      if (data['updatedAt'] is Timestamp) {
        updatedAt = (data['updatedAt'] as Timestamp).toDate();
      }

      await cacheService.savePriceCache(
        uid: uid,
        items: items,
        updatedAt: updatedAt,
        expiresAt: userDoc.expiresAt,
      );

      return PriceRepositoryResult(
        items: items,
        updatedAt: updatedAt,
        expiresAt: userDoc.expiresAt,
        isSubscribed: true,
        fromCache: false,
      );
    } catch (e) {
      // Fallback to cache if server fetch failed
      if (cachedItems != null) {
        return PriceRepositoryResult(
          items: cachedItems,
          updatedAt: cacheService.getUpdatedAt(),
          expiresAt: userDoc.expiresAt,
          isSubscribed: true,
          fromCache: true,
          errorMessage: 'Failed to update rates. Showing cached rates.',
        );
      }
      return PriceRepositoryResult(
        items: [],
        expiresAt: userDoc.expiresAt,
        isSubscribed: true,
        fromCache: false,
        errorMessage: 'Error loading prices: $e',
      );
    }
  }

  // Admin Methods

  Future<List<PriceItem>> getAdminPrices() async {
    final priceDoc = await _db
        .collection('prices')
        .doc('today')
        .get();

    if (!priceDoc.exists || priceDoc.data() == null) return [];
    final data = priceDoc.data()!;
    final rawItems = data['items'] as List? ?? [];
    return rawItems
        .map((e) => PriceItem.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> saveAdminPrices(List<PriceItem> items) async {
    final itemsMap = items.map((e) => e.toMap()).toList();
    await _db.collection('prices').doc('today').set({
      'items': itemsMap,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<List<UserDocument>> searchUsersByPhone(String query) async {
    return searchUsers(query);
  }

  Future<List<UserDocument>> searchUsers(String query) async {
    final cleanQuery = query.trim();
    if (cleanQuery.isEmpty) return [];

    final Map<String, UserDocument> resultsMap = {};

    // 1. Search by phone
    try {
      final phoneSnap = await _db
          .collection('users')
          .where('phone', isEqualTo: cleanQuery)
          .limit(10)
          .get();
      for (var d in phoneSnap.docs) {
        resultsMap[d.id] = UserDocument.fromMap(d.id, d.data());
      }
    } catch (_) {}

    // 2. Search by email
    try {
      final emailSnap = await _db
          .collection('users')
          .where('email', isEqualTo: cleanQuery.toLowerCase())
          .limit(10)
          .get();
      for (var d in emailSnap.docs) {
        resultsMap[d.id] = UserDocument.fromMap(d.id, d.data());
      }
    } catch (_) {}

    // 3. Fallback: Recent users matching name or email or phone
    try {
      final recentSnap = await _db
          .collection('users')
          .orderBy('createdAt', descending: true)
          .limit(30)
          .get();
      for (var d in recentSnap.docs) {
        final user = UserDocument.fromMap(d.id, d.data());
        final matchName = user.name.toLowerCase().contains(cleanQuery.toLowerCase());
        final matchEmail = user.email.toLowerCase().contains(cleanQuery.toLowerCase());
        final matchPhone = user.phone.contains(cleanQuery);
        if (matchName || matchEmail || matchPhone) {
          resultsMap[d.id] = user;
        }
      }
    } catch (_) {}

    return resultsMap.values.toList();
  }

  Future<void> activateUserSubscription({
    required String uid,
    required DateTime newExpiryDate,
  }) async {
    await _db.collection('users').doc(uid).update({
      'expiresAt': Timestamp.fromDate(newExpiryDate),
    });
  }

  Future<void> deactivateUserSubscription(String uid) async {
    await _db.collection('users').doc(uid).update({
      'expiresAt': FieldValue.serverTimestamp(),
    });
  }

  static DateTime calculateNewExpiry({
    required DateTime? currentExpiresAt,
    required Duration duration,
    DateTime? nowOverride,
  }) {
    final now = nowOverride ?? DateTime.now();
    DateTime base = now;
    if (currentExpiresAt != null && currentExpiresAt.isAfter(now)) {
      base = currentExpiresAt;
    }

    final targetYear = base.year + (duration.inDays >= 365 ? 1 : 0);
    final targetMonth = base.month + (duration.inDays >= 28 && duration.inDays < 365 ? 1 : 0);

    if (duration.inDays >= 365) {
      return DateTime(targetYear, base.month, base.day, base.hour, base.minute);
    } else if (duration.inDays >= 28 && duration.inDays <= 31) {
      final actualYear = base.month == 12 ? base.year + 1 : base.year;
      final actualMonth = base.month == 12 ? 1 : base.month + 1;
      final daysInTargetMonth = DateTime(actualYear, actualMonth + 1, 0).day;
      final clampedDay = base.day > daysInTargetMonth ? daysInTargetMonth : base.day;
      return DateTime(actualYear, actualMonth, clampedDay, base.hour, base.minute);
    } else {
      return base.add(duration);
    }
  }
}
