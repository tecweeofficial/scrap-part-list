# PRD: Scrap Price App

**Version:** 1.0 (Draft) | **Date:** 29 Nov 2026 | **App ka naam:** TBD

Status: **Confirmed** = discussion me tay hua. **Proposed** = salah, client se confirm karna hai.

## 1. Problem aur Goal
Client scrap parts ka kaam karta hai. Wo roz ke rate app me daalna chahta hai. Active subscription wale users login karke wo rate dekhenge.

**Success ke maapdand (Proposed):**
- Admin 5 minute ke andar roz ke rate update kar sake.
- Saved list wala user app kholte hi rate dekh sake.
- Server bina active subscription wale user ko rate na de.
- Normal use me database free limit ke andar rahe.

## 2. Users
| Role | Kaam |
|---|---|
| Admin (client) | Rate aur items manage karna, subscription set karna |
| User (lagbhag 2000) | Rate dekhna, search aur filter karna |

## 3. MVP features

### User
| ID | Requirement | Status |
|---|---|---|
| U1 | Naam, phone, email aur password se account | Proposed |
| U2 | Login ek baar, uske baad session yaad rahe | Proposed |
| U3 | Password reset email se | Proposed |
| U4 | Home screen: item naam, rate, unit ki list | Confirmed |
| U5 | Upar rate update ki date aur time | Confirmed (date/time), Proposed (update ka time) |
| U6 | Naam se search aur category filter | Confirmed (search/filter), Proposed (category) |
| U7 | Subscription khatam ya inactive: koi rate nahi dikhe | Confirmed |
| U8 | Inactive screen: "Aapka subscription active nahi hai", Refresh, Logout | Proposed |
| U9 | List phone me cache ho, din me 3 time update | Confirmed |
| U10 | Manual Refresh, 30 minute me ek baar | Proposed |
| U11 | Account delete karne ka option | Proposed (Play Store ke liye zaroori) |

### Admin
| ID | Requirement | Status |
|---|---|---|
| A1 | Isi app me admin screen | Proposed |
| A2 | Item add, edit, delete | Proposed |
| A3 | Har item ka unit chunna: kg, gram, quintal, ton, piece, custom | Confirmed (unit chunna) |
| A4 | Sab changes ek "Save" button se | Proposed |
| A5 | Save se pehle confirm; 20% se zyada badle rate highlight | Proposed |
| A6 | User ko phone number se search | Proposed |
| A7 | Subscription set karna: 1 mahina, 1 saal ya custom date | Confirmed (manual set), Proposed (duration) |
| A8 | Subscription band karna | Proposed |

## 4. Business rules
- Sab jagah ek hi rate (shuru me).
- Client din me ek baar, subah 9 baje se rate update karega.
- Cache slots (time Proposed, India time): **9:00–13:00, 13:00–17:00, 17:00–agle din 9:00**.
- Har slot me pehli baar app kholne par naya data aayega. Background fetch nahi hoga.
- Renewal: nayi expiry, aaj aur purani expiry me se jo baad ki ho, usme duration jodkar.
- Payment app ke bahar admin sambhalega. App me payment button, QR, link ya payment message nahi hoga.

## 5. User flow
**User:** Signup → Inactive screen → Admin activate kare → Refresh → Rate list

**Admin:** Login → Items edit → Save → Confirm. Alag se: Phone search → Duration chuno → Activate

## 6. Non-functional requirements
- Platform: Android. UI bhasha: TBD (Hindi, English ya dono).
- Lagbhag 2000 users.
- Maximum 500 items (Proposed).
- Saved list internet ke bina 24 ghante tak dikh sakti hai, subscription expiry se aage nahi (Proposed).

## 7. MVP me shamil nahi
In-app payment, Cloud Functions, push notification, price history, graph, city-wise rate, iOS app, alag web admin panel.

## 8. Risks
| Risk | Upay |
|---|---|
| Play Payments policy: bahar payment lekar digital content kholna | Publish se pehle current policy check; client ko likhit me batana |
| Free limit khatam hona | Cache, usage monitoring, zaroorat par Blaze |
| Client rate late daale | Update time dikhana, "Aaj ke rate abhi update nahi hue" message |
| Galat rate save hona | Confirm screen, highlight |
| Sudhara rate cache ki wajah se der se dikhe | Refresh button |
| Ek login kai log use karein | MVP me rok nahi hai; client ko batana |

## 9. Open decisions
- [ ] Distribution: Play Store ya APK
- [ ] Admin panel isi app me (confirm)
- [ ] Slot ke time (confirm)
- [ ] Bhasha, app ka naam, logo
- [ ] Budget aur deadline
- [ ] Subscription price aur duration (app ke bahar)
- [ ] Database ka free limit se upar ka kharcha client dega (likhit me)

## 10. Acceptance criteria
- Inactive ya expired user ko server se rate na mile.
- User apni expiry ya role na badal sake.
- Ek slot me fetch safal hone ke baad dobara kholne par Firestore se price fetch na ho.
- Search aur filter se koi naya database read na ho.
- Logout par price cache delete ho.
