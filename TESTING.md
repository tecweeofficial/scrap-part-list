# Testing Plan

## 1. Security rules (Firebase Emulator)
Test accounts: logged-out, naya user, active user, expired user, admin (bina `users` document ke bhi).

| # | Test | Expected |
|---|---|---|
| R1 | Logged-out `prices/today` padhe | Deny |
| R2 | Naya user (bina expiresAt) rate padhe | Deny |
| R3 | Expired user rate padhe | Deny |
| R4 | Active user rate padhe | Allow |
| R5 | Admin bina `users` document ke rate padhe | Allow |
| R6 | User signup me `expiresAt` daale | Deny |
| R7 | User apni `expiresAt` update kare | Deny |
| R8 | User `admins/{uid}` banaye | Deny |
| R9 | User doosre ka document padhe ya users list kare | Deny |
| R10 | Galat phone ya doosri email se signup | Deny |
| R11 | User rate likhe | Deny |
| R12 | Admin sahi rate save kare | Allow |
| R13 | Admin user ka naam badle | Deny |
| R14 | Admin phone se user search kare | Allow |
| R15 | User apna document delete kare | Allow |
| R16 | User doosre ka document delete kare | Deny |

## 2. Cache
| Test | Expected |
|---|---|
| Pehli baar open | Server fetch |
| Usi slot me dobara | Cache |
| 12:59 fetch, 13:00 open | Server fetch |
| 18:00 fetch, agle din 08:00 open | Cache |
| 08:00 fetch, 09:00 open | Server fetch |
| Fetch fail | `lastFetchAt` na badle |
| Offline, 24 ghante ke andar | Cache + warning |
| Offline, 24 ghante se purana | Rate na dikhe |
| Expiry screen khuli hone par | List hat jaye |
| Phone ki ghadi peeche | Server fetch ki koshish |
| Logout, doosra user login | Purana cache na dikhe |
| Refresh 30 minute se pehle | Request na jaye |

## 3. UI
- Search: poora naam, aadha naam, bada/chhota akshar, koi result nahi.
- Search aur category filter saath me.
- Har unit sahi dikhe; decimal rate sahi dikhe.
- 500 items par scroll theek ho.
- Chhoti screen aur bade font par layout na tute.

## 4. Admin
- Khaali naam, 0 ya negative price save na ho.
- 20% se zyada badlav highlight ho.
- Offline save ko safal na dikhaye.
- 31 January + 1 mahina sahi date de.
- Active user ke renewal par bache din na kate.

## 5. Release se pehle
- 10–20 users ke saath pilot.
- Console me ek fetch ke asli reads/size naapein aur estimate update karein.
- Kam se kam purane aur naye Android phone par test.
- App Check release build me kaam kare.
