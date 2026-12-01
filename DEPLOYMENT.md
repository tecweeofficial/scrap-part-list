# Setup aur Deployment

## 1. Firebase setup
1. Client ke account me Firebase project banayein. Testing ke liye alag dev project rakhein.
2. Authentication me Email/Password on karein.
3. Firestore banayein: Standard edition, **default database**, production mode, `asia-south1` ya `asia-south2`.
4. Android app jodein: `flutterfire configure`.
5. Pehle admin ka account banayein, uski UID copy karein, console me `admins/{uid}` document banayein (`createdAt` field ke saath).
6. Rules `firestore.rules` file me rakhein ([SECURITY.md](SECURITY.md)).

## 2. Local development
```bash
flutter pub get
npm install -g firebase-tools
firebase login
firebase init          # Firestore aur Emulators chunein
firebase emulators:start
flutter run
```
App ko debug build me emulator se jodne ka code bhi lagana hoga (`useAuthEmulator`, `useFirestoreEmulator`). Firestore emulator ke liye Java chahiye.

## 3. Rules deploy
```bash
firebase use <project-id>
firebase deploy --only firestore:rules
```
Pehle rule tests pass hon. Project ID dobara check karein.

## 4. Release build
- Package name final karein (publish ke baad nahi badalta).
- Release signing keystore banayein aur backup rakhein.
- Release ki SHA-256 fingerprint Firebase me jodein.
```bash
flutter build appbundle --release   # Play Store
flutter build apk --release         # Direct APK
```

## 5. Distribution
**Play Store:** client ke naam ka developer account, privacy policy, Data safety form, account deletion, review ke liye test login. Payments policy, testing requirement aur target API level publish ke waqt official Play Console Help me check karein.

**APK:** sirf client ke official channel se dein. Update khud bhejna hoga; same keystore se sign karein. Direct distribution par lagu Android developer verification rules bhi check karein.

## 6. Monitoring
- Firestore Usage: pehle hafte roz dekhein.
- Reads 35,000–40,000/day ke aas-paas aayein to Blaze upgrade par faisla lein.
- Egress aur storage bhi dekhein.
- Blaze lene par billing account client ka ho aur budget alert lagayein. Alert kharcha rokta nahi.

## 7. Backup
Is plan me automatic backup shamil nahi hai. Admin ke rate ki copy (sheet ya export) rakhein. Galti hone par wahan se dobara daalein. User data ka backup tareeka launch se pehle tay karein.

## 8. Launch checklist
- [ ] Rule tests pass
- [ ] Release build asli phone par test
- [ ] App Check verify
- [ ] Admin account me 2-step verification
- [ ] Privacy policy live
- [ ] Client ko limits, kharcha aur Play policy risk likh kar diye
- [ ] Keystore backup
