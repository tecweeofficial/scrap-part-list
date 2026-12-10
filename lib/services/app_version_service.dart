import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AppVersionService {
  static const String currentVersion = '1.0.0';

  static Future<void> checkForUpdates(BuildContext context) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('settings')
          .get();

      if (!doc.exists || doc.data() == null) return;

      final data = doc.data()!;
      final latestVersion = data['latest_version']?.toString() ?? '1.0.0';
      final downloadUrl = data['download_url']?.toString() ??
          'https://github.com/tecweeofficial/scrap-part-list/releases/latest/download/app-release.apk';
      final isForceUpdate = data['force_update'] == true;

      if (_isVersionLower(currentVersion, latestVersion)) {
        if (!context.mounted) return;

        showDialog(
          context: context,
          barrierDismissible: !isForceUpdate,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: const Row(
              children: [
                Icon(Icons.system_update, color: Color(0xFF1E3A8A)),
                SizedBox(width: 10),
                Text(
                  'New Update Available!',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            content: Text(
              'Scrap Price App ka naya version ($latestVersion) available hai. Naye features ke liye abhi update karein.',
              style: const TextStyle(fontSize: 14),
            ),
            actions: [
              if (!isForceUpdate)
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Later'),
                ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E3A8A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                },
                child: const Text('UPDATE NOW'),
              ),
            ],
          ),
        );
      }
    } catch (_) {}
  }

  static bool _isVersionLower(String current, String latest) {
    List<int> c = current.split('.').map((e) => int.tryParse(e) ?? 0).toList();
    List<int> l = latest.split('.').map((e) => int.tryParse(e) ?? 0).toList();

    for (int i = 0; i < 3; i++) {
      int curr = i < c.length ? c[i] : 0;
      int lat = i < l.length ? l[i] : 0;
      if (lat > curr) return true;
      if (lat < curr) return false;
    }
    return false;
  }
}
