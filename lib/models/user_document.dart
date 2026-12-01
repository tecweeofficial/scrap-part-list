import 'package:cloud_firestore/cloud_firestore.dart';

class UserDocument {
  final String uid;
  final String name;
  final String phone;
  final String email;
  final DateTime? createdAt;
  final DateTime? expiresAt;

  UserDocument({
    required this.uid,
    required this.name,
    required this.phone,
    required this.email,
    this.createdAt,
    this.expiresAt,
  });

  bool isSubscribed([DateTime? now]) {
    final checkTime = now ?? DateTime.now();
    if (expiresAt == null) return false;
    return expiresAt!.isAfter(checkTime);
  }

  factory UserDocument.fromMap(String uid, Map<String, dynamic> map) {
    DateTime? parseTimestamp(dynamic val) {
      if (val is Timestamp) return val.toDate();
      if (val is DateTime) return val;
      if (val is String) return DateTime.tryParse(val);
      if (val is int) return DateTime.fromMillisecondsSinceEpoch(val);
      return null;
    }

    return UserDocument(
      uid: uid,
      name: map['name']?.toString() ?? '',
      phone: map['phone']?.toString() ?? '',
      email: map['email']?.toString() ?? '',
      createdAt: parseTimestamp(map['createdAt']),
      expiresAt: parseTimestamp(map['expiresAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      if (createdAt != null) 'createdAt': Timestamp.fromDate(createdAt!),
      if (expiresAt != null) 'expiresAt': Timestamp.fromDate(expiresAt!),
    };
  }
}
