import 'firestore_helpers.dart';

/// The signed-in user: Firebase Auth identity + Firestore profile at
/// users/{uid} (displayName, email, photoURL, createdAt, updatedAt,
/// preferences, notificationSettings).
class UserProfile {
  final String uid;
  final String name;
  final String email;
  final String photoUrl;
  final String intention;
  final String reminderTime;
  final Map<String, dynamic> preferences;
  final Map<String, dynamic> notificationSettings;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const UserProfile({
    this.uid = '',
    required this.name,
    required this.email,
    this.photoUrl = '',
    this.intention = 'Feel calmer every day',
    this.reminderTime = '08:00',
    this.preferences = const {},
    this.notificationSettings = const {},
    this.createdAt,
    this.updatedAt,
  });

  String get displayName => name;
  String get photoURL => photoUrl;

  UserProfile copyWith({
    String? uid,
    String? name,
    String? email,
    String? photoUrl,
    String? intention,
    String? reminderTime,
    Map<String, dynamic>? preferences,
    Map<String, dynamic>? notificationSettings,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      intention: intention ?? this.intention,
      reminderTime: reminderTime ?? this.reminderTime,
      preferences: preferences ?? this.preferences,
      notificationSettings: notificationSettings ?? this.notificationSettings,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory UserProfile.fromMap(String uid, Map<String, dynamic> map) {
    final preferences = mapOr(map['preferences']);
    final reminder = mapOr(preferences['reminderSettings']);
    return UserProfile(
      uid: uid,
      name: stringOr(map['displayName'] ?? map['name'], 'StillSpace Friend'),
      email: stringOr(map['email']),
      photoUrl: stringOr(map['photoURL'] ?? map['photoUrl']),
      intention: stringOr(preferences['intention'], 'Feel calmer every day'),
      reminderTime: stringOr(reminder['time'], '08:00'),
      preferences: preferences,
      notificationSettings: mapOr(map['notificationSettings']),
      createdAt: parseFirestoreDate(map['createdAt']),
      updatedAt: parseFirestoreDate(map['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    final mergedPreferences = <String, dynamic>{
      ...preferences,
      'intention': intention,
      'theme': preferences['theme'] ?? 'light',
      'preferredCategories': preferences['preferredCategories'] ?? <String>[],
      'soundPreferences':
          preferences['soundPreferences'] ?? <String, dynamic>{},
      'reminderSettings': {
        ...mapOr(preferences['reminderSettings']),
        'time': reminderTime,
      },
    };
    return {
      'uid': uid,
      'displayName': name,
      'email': email,
      'photoURL': photoUrl,
      'preferences': mergedPreferences,
      'notificationSettings': notificationSettings,
    };
  }
}
