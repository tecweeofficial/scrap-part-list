# TRD: Scrap Price App

**Version:** 1.0 (Draft) | **Date:** 29 Nov 2026 | Requirements: [PRD.md](PRD.md)

## 1. Stack (Proposed)
| Layer | Technology |
|---|---|
| App | Flutter (Dart), Android |
| Login | Firebase Authentication (email + password) |
| Database | Cloud Firestore, Standard edition |
| Location | `asia-south1` (Mumbai) ya `asia-south2` (Delhi); baad me seedha nahi badalti |
| App protection | Firebase App Check (Play Integrity) |
| Local cache | `shared_preferences` |
| Plan | Spark (free); Cloud Functions nahi |

Packages: `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_app_check`, `shared_preferences`. Setup ke waqt latest stable version lein.

## 2. Architecture
```
Admin ──write──► Firestore ──get (slot ke hisaab se)──► User app ──► Local cache
                     ▲
              Security Rules (access control)
Firebase Auth ──► dono ki pehchaan
```
Admin aur user ek hi app aur ek hi Firebase project use karte hain.

## 3. Data model

### `admins/{uid}`
Sirf Firebase console se banta hai. Field: `createdAt` (timestamp).

### `users/{uid}`
| Field | Type | Kaun likhta hai |
|---|---|---|
| `name` | string (1–60) | User, signup par |
| `phone` | string, 10 digit | User, signup par |
| `email` | string, Auth email jaisa | User, signup par |
| `createdAt` | server timestamp | User, signup par |
| `expiresAt` | timestamp (optional) | Sirf admin |

Phone verified nahi hai aur unique hone ki guarantee nahi. Activate karne se pehle admin naam aur email milaye.

### `prices/today`
| Field | Type |
|---|---|
| `updatedAt` | server timestamp |
| `items` | array of map |

Item: `id` (string), `name` (string), `category` (string), `price` (number > 0), `unit` (string).

Ek document ki limit 1 MiB hai. Target size lagbhag 10 KB rakhein; photos na daalein. Bada size hone par download limit jaldi bharegi.

## 4. Screens
| Screen | Role |
|---|---|
| Login / Signup / Password reset | Sab |
| Price list (search, category chips, Refresh) | User |
| Inactive (message, Refresh, Logout) | User |
| Account (Logout, Delete account) | User |
| Price editor + confirm dialog | Admin |
| User search + subscription | Admin |

## 5. Code structure
```
lib/
  main.dart
  models/        price_item.dart, price_cache.dart
  services/      auth_service.dart, price_repository.dart,
                 cache_service.dart, slot_policy.dart
  screens/auth/  screens/user/  screens/admin/
```
Pehle bani `price_screen.dart` live stream use karti hai. Use badalkar `price_repository` se data lena hai.

## 6. Startup flow
1. Auth session nahi → Login.
2. Role: pehli baar `admins/{uid}` get karke UID ke saath cache karein. Ye sirf UI ke liye hai; asli check rules karte hain.
3. Admin → admin screen. User → cache policy.

`persistenceEnabled: false` rakhein. Firestore reads `Source.server` se karein.

## 7. Cache policy

Cache fields: `uid`, `items`, `updatedAt`, `lastFetchAt`, `expiresAt`.

```dart
DateTime slotStart(DateTime now) {
  DateTime at(int h) => DateTime(now.year, now.month, now.day, h);
  if (now.hour >= 17) return at(17);
  if (now.hour >= 13) return at(13);
  if (now.hour >= 9) return at(9);
  return DateTime(now.year, now.month, now.day - 1, 17);
}

bool needsFetch(DateTime now, DateTime? lastFetchAt) =>
    lastFetchAt == null ||
    now.isBefore(lastFetchAt) || // phone ki ghadi peeche hui
    lastFetchAt.isBefore(slotStart(now));
```
Ye phone ka local time use karta hai (maan kar ki phone India time par hai).

**Fetch ke steps:**
1. `users/{uid}` server se get karein.
2. `expiresAt` nahi hai ya beet chuka → cache delete, Inactive screen. Prices request na karein.
3. `prices/today` get karein.
4. Safal hone par hi cache aur `lastFetchAt` save karein.

**Dikhane ke rules:**
| Condition | Result |
|---|---|
| Cache ka `uid` alag | Cache delete |
| `now >= expiresAt` | Cache delete, phir server se check |
| `permission-denied` | Cache delete, Inactive screen |
| Network error, `lastFetchAt` 24 ghante ke andar | Cache + warning |
| Network error, cache purana ya nahi | Error + retry |
| Logout / account delete | Cache delete |

- Screen khuli ho to expiry ke liye timer lagayein, aur app resume hone par expiry aur slot dobara check karein.
- 9 baje ke baad `updatedAt` aaj ka nahi hai to "Aaj ke rate abhi update nahi hue" dikhayein.
- Manual Refresh: har 30 minute me ek koshish. Last attempt ka time save karein.
- Search aur category filter memory me loaded list par chalein.

## 8. Admin logic
- Editor khulte hi rate server se load ho, cache se nahi.
- Save: validate → confirm (20% se zyada badlav highlight) → poora `prices/today` set karein, `updatedAt: FieldValue.serverTimestamp()`.
- Do admin phone se ek saath edit na karein; baad wala save pehle wale ko mita dega.
- User search: `where('phone', isEqualTo: phone).limit(10)`. Saare users load na karein.
- Activate: `base = max(abhi, purani expiresAt)`, phir duration jodein. Sirf `expiresAt` update karein. Mahine ke aakhri din (jaise 31 Jan) ko agle mahine ke aakhri din par clamp karein.
- Deactivate: `expiresAt = FieldValue.serverTimestamp()`.
- Admin ke phone ka time galat ho to expiry galat ban sakti hai. Save se pehle nayi expiry date dikhayein.
- User ke phone par pehle se cached list, deactivate ke baad bhi agle fetch tak dikh sakti hai.

## 9. Usage estimate
Maan kar: 2000 users × 3 fetch × lagbhag 3 reads = **18,000 reads/day**.

Free limit: 50,000 reads, 20,000 writes, 20,000 deletes per day; 1 GiB storage; 10 GiB/month egress.

Download: 10 KB × 3 fetch × 2000 users × 30 din = **lagbhag 1.8 GB/month**.

500 items par list lagbhag 60 KB ho sakti hai. Tab yahi hisaab lagbhag 10.8 GB/month hoga, jo 10 GiB free limit se thoda upar hai. Item badhne par size naapein.

Refresh, signup, admin kaam aur inactive users ke reads alag hain. Inactive user har app start par check ho sakta hai. Asli usage console me naapein.

## 10. Error handling
Har screen me loading, empty, offline, permission-denied aur quota (`resource-exhausted`) state ho. Raw error user ko na dikhayein.

## 11. Aage (Roadmap)
Price history, push notification, city-wise rate, subscription log, web admin panel, Blaze + Cloud Functions + Play Billing.
