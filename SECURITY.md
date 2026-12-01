# Security: Scrap Price App

> Neeche ke rules abhi test nahi hue hain. Deploy se pehle [TESTING.md](TESTING.md) ke saare rule tests Emulator me chalayein.

## 1. Asset aur threats
| Threat | Control | Bacha hua risk |
|---|---|---|
| Bina subscription rate padhna | Firestore rules me `expiresAt > request.time` | Paid user data copy karke share kar sakta hai |
| User apni expiry badle | Update sirf admin | Admin account hack |
| User khud admin bane | `admins` par client write band | Console account hack |
| Doosre user ka data padhna | Sirf apna document | — |
| Fake signup / quota abuse | App Check, monitoring | Poori tarah rok nahi |
| Phone ki date badalna | Server rules server time use karte hain | Saved cache dekha ja sakta hai |
| Root phone se cache padhna | Expiry/logout par delete | Cache tamper-proof nahi |
| Account sharing | MVP me control nahi | Revenue loss |

## 2. Firestore rules (`firestore.rules`)
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    function signedIn() { return request.auth != null; }

    function isOwner(uid) {
      return signedIn() && request.auth.uid == uid;
    }

    function isAdmin() {
      return signedIn() &&
        exists(/databases/$(database)/documents/admins/$(request.auth.uid));
    }

    function isSubscribed() {
      return signedIn() &&
        get(/databases/$(database)/documents/users/$(request.auth.uid))
          .data.expiresAt > request.time;
    }

    function validNewUser() {
      let d = request.resource.data;
      return d.keys().hasOnly(['name', 'phone', 'email', 'createdAt'])
        && d.keys().hasAll(['name', 'phone', 'email', 'createdAt'])
        && d.name is string && d.name.size() > 0 && d.name.size() <= 60
        && d.phone is string && d.phone.matches('^[0-9]{10}$')
        && d.email == request.auth.token.email
        && d.createdAt == request.time;
    }

    match /admins/{uid} {
      allow get: if isOwner(uid);
    }

    match /users/{uid} {
      allow read: if isOwner(uid) || isAdmin();
      allow create: if isOwner(uid) && validNewUser();
      allow update: if isAdmin()
        && request.resource.data.diff(resource.data)
             .affectedKeys().hasOnly(['expiresAt'])
        && request.resource.data.expiresAt is timestamp;
      allow delete: if isOwner(uid);
    }

    match /prices/today {
      allow get: if isSubscribed() || isAdmin();
      allow create, update: if isAdmin()
        && request.resource.data.keys().hasOnly(['items', 'updatedAt'])
        && request.resource.data.items is list
        && request.resource.data.items.size() <= 500
        && request.resource.data.updatedAt == request.time;
    }
  }
}
```
- Jo path rules me allow nahi hai, wo band hai.
- Rules array ke har item ko alag se validate nahi kar rahe. Naam, price aur unit ki validation admin app me karein.

## 3. Admin account
- Strong, alag password. Kisi se share na karein.
- Admin ke Google/Firebase aur email account par 2-step verification on karein.
- Admin phone par screen lock rakhein.
- Firebase project client ke account me ho; developer ko zaroorat bhar access. Handover ke baad extra access hatayein.
- Phone kho jaye to turant `admins/{uid}` document delete karein, phir account disable karke password badlein.

## 4. App security
- App Check pehle monitor mode me chalayein, sahi traffic verify karke enforce karein.
- APK se distribution ho to Play Integrity ki setup aur asli devices par alag se testing karein.
- App Check rules ka replacement nahi hai.
- Release build me debug provider na ho.
- Service account key app ya GitHub me kabhi na daalein.
- Signing keystore aur uske password Git me na daalein; surakshit backup rakhein.
- Firebase API key secret password nahi hai, par Google Cloud console me uski restrictions check karein. Data ki suraksha rules se hoti hai.
- Logs me password, token ya phone number print na karein.
- Authentication me email enumeration protection on rakhein.

## 5. Privacy
- Sirf naam, phone, email aur subscription expiry store karein.
- Privacy policy banayein: kya data, kyun, delete kaise hoga.
- Account delete: dobara login (re-authentication) → `users/{uid}` delete → Auth account delete → cache delete. Beech me fail ho to retry karayein.
- Play Store ke liye account deletion ka web link aur Data safety form bhi chahiye. Current policy check karein.
- Lagu data protection kanoon ke liye qualified salah lein.

## 6. Incident checklist
1. Asar wale account ko disable karein.
2. Admin access aur rules check karein.
3. Usage dashboard me unusual reads/writes dekhein.
4. Password badlein; leak hui key revoke karein.
5. Rates verify karke dobara save karein.
6. Client ko likh kar batayein ki kya hua.
