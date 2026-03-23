import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
abstract class UserProfile with _$UserProfile {
  const UserProfile._();

  const factory UserProfile({
    required String uid,
    required String email,
    String? displayName,
    String? photoUrl,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    @Default(false) bool isPro,
    @Default(false) bool isLifetime,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  /// Constructs a [UserProfile] from a Firestore document snapshot,
  /// converting Timestamp fields to DateTime.
  factory UserProfile.fromFirestore(DocumentSnapshot<Object?> doc) {
    final data = doc.data() as Map<String, dynamic>;
    final jsonSafe = Map<String, dynamic>.from(data)
      ..remove('createdAt')
      ..remove('lastLoginAt');

    return UserProfile.fromJson({...jsonSafe, 'uid': doc.id}).copyWith(
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      lastLoginAt: (data['lastLoginAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Converts this profile to a Firestore-writable map.
  Map<String, dynamic> toFirestore() {
    final map = toJson();
    map['createdAt'] = createdAt != null
        ? Timestamp.fromDate(createdAt!)
        : FieldValue.serverTimestamp();
    map['lastLoginAt'] = lastLoginAt != null
        ? Timestamp.fromDate(lastLoginAt!)
        : FieldValue.serverTimestamp();
    return map;
  }
}
