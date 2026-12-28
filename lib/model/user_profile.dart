/// Local demo profile. In the Firebase phase this becomes the
/// Firebase Auth user + a Firestore profile document.
class UserProfile {
  final String name;
  final String email;
  final String intention;
  final String reminderTime;

  const UserProfile({
    required this.name,
    required this.email,
    this.intention = 'Feel calmer every day',
    this.reminderTime = '08:00',
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? intention,
    String? reminderTime,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      intention: intention ?? this.intention,
      reminderTime: reminderTime ?? this.reminderTime,
    );
  }
}
