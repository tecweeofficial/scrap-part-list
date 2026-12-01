# Scrap Price App: Documentation

Scrap parts ke daily rate dikhane wali Android app. Admin rate aur subscription manage karta hai; active users rate dekhte hain.

**Status:** Planning (29 Nov 2026). Code abhi poora nahi bana hai.

| Document | Kya hai |
|---|---|
| [PRD.md](PRD.md) | Product requirements, scope, open decisions |
| [TRD.md](TRD.md) | Architecture, data model, cache logic |
| [SECURITY.md](SECURITY.md) | Threats, Firestore rules, privacy |
| [TESTING.md](TESTING.md) | Test cases |
| [DEPLOYMENT.md](DEPLOYMENT.md) | Setup, release, monitoring |
| [USER_GUIDE.md](USER_GUIDE.md) | User aur admin ke liye guide |

**Stack (Proposed):** Flutter, Firebase Auth, Cloud Firestore (Spark plan).

## Development order
1. Firebase setup aur login
2. Security rules aur unke tests
3. Admin price editor
4. User price list, search, filter
5. Cache logic
6. Subscription management
7. Account deletion, App Check
8. Testing, pilot, release

Free limits, pricing aur Play policy badal sakte hain. Launch se pehle official pages check karein.
