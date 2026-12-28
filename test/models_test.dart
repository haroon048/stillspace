import 'package:flutter_test/flutter_test.dart';
import 'package:stillspace/model/favorite_item.dart';
import 'package:stillspace/model/journal_entry.dart';
import 'package:stillspace/model/mood_entry.dart';
import 'package:stillspace/model/reflection.dart';
import 'package:stillspace/model/sound_item.dart';
import 'package:stillspace/model/story.dart';
import 'package:stillspace/model/user_profile.dart';

void main() {
  group('Story', () {
    test('fromMap reads Firestore fields and splits content', () {
      final story = Story.fromMap('doc1', {
        'title': 'A Story',
        'slug': 'a-story',
        'description': 'Short',
        'content': 'Para one.\n\nPara two.',
        'coverImage': 'https://example.com/cover.jpg',
        'category': 'Nature',
        'author': 'StillSpace Studio',
        'readingTime': 5,
        'featured': true,
        'published': true,
        'createdAt': '2026-12-01T00:00:00.000Z',
      });
      expect(story.id, 'doc1');
      expect(story.slug, 'a-story');
      expect(story.excerpt, 'Short');
      expect(story.body, ['Para one.', 'Para two.']);
      expect(story.minutes, 5);
      expect(story.featured, isTrue);
      expect(story.createdAt, isNotNull);
    });

    test('toMap round-trips through fromMap', () {
      const story = Story(
        id: 'x',
        title: 'T',
        category: 'Calm Mind',
        excerpt: 'E',
        minutes: 3,
        image: 'assets/images/forest.jpg',
        author: 'A',
        body: ['One', 'Two'],
      );
      final back = Story.fromMap('x', story.toMap());
      expect(back.title, 'T');
      expect(back.slug, 'x');
      expect(back.body, ['One', 'Two']);
      expect(back.published, isTrue);
    });
  });

  group('SoundItem', () {
    test('fromMap + remote audio detection', () {
      final sound = SoundItem.fromMap('rain', {
        'title': 'Gentle Rain',
        'description': 'Soft',
        'category': 'Nature',
        'imageUrl': 'https://example.com/rain.jpg',
        'audioUrl': 'https://example.com/rain.wav',
        'duration': 30,
        'published': true,
      });
      expect(sound.name, 'Gentle Rain');
      expect(sound.hasRemoteAudio, isTrue);
      expect(sound.toMap()['audioUrl'], 'https://example.com/rain.wav');
    });
  });

  group('JournalEntry', () {
    test('Firestore map uses content; fromMap accepts content or body', () {
      final entry = JournalEntry(
        id: 'e1',
        title: 'Today',
        body: 'Dear diary',
        category: 'Daily',
        mood: 'calm',
        createdAt: DateTime(2026, 12, 29),
      );
      expect(entry.toFirestoreMap()['content'], 'Dear diary');
      final fromFirestore = JournalEntry.fromMap({
        'title': 'Today',
        'content': 'Dear diary',
        'category': 'Daily',
      }, id: 'e1');
      expect(fromFirestore.body, 'Dear diary');
      final fromLocal = JournalEntry.fromJson(entry.toJson());
      expect(fromLocal.body, 'Dear diary');
      expect(fromLocal.mood, 'calm');
    });
  });

  group('UserProfile', () {
    test('fromMap reads preferences; toMap writes Firestore shape', () {
      final profile = UserProfile.fromMap('uid1', {
        'displayName': 'Haroon',
        'email': 'h@example.com',
        'photoURL': 'https://example.com/p.jpg',
        'preferences': {
          'intention': 'Sleep more deeply',
          'reminderSettings': {'time': '21:00'},
        },
        'notificationSettings': {'dailyReminder': true},
      });
      expect(profile.name, 'Haroon');
      expect(profile.intention, 'Sleep more deeply');
      expect(profile.reminderTime, '21:00');

      final map = profile.toMap();
      expect(map['uid'], 'uid1');
      expect(map['displayName'], 'Haroon');
      expect((map['preferences'] as Map)['theme'], 'light');
      expect(map.containsKey('role'), isFalse);
      expect(map.containsKey('admin'), isFalse);
    });
  });

  group('Reflection / MoodEntry / FavoriteItem', () {
    test('reflection round-trip', () {
      const reflection = Reflection(
        id: 'r1',
        thought: 'Breathe',
        affirmation: 'I am calm',
        gratitudePrompt: 'Name one thing',
        question: 'What is enough?',
      );
      final back = Reflection.fromMap('r1', reflection.toMap());
      expect(back.thought, 'Breathe');
      expect(back.published, isTrue);
    });

    test('mood entry round-trip', () {
      final entry = MoodEntry(
        id: 'm1',
        mood: 'calm',
        note: 'Good walk',
        createdAt: DateTime(2026, 12, 29),
      );
      final back = MoodEntry.fromJson(entry.toJson());
      expect(back.mood, 'calm');
      expect(back.note, 'Good walk');
      expect(entry.toFirestoreMap(), {'mood': 'calm', 'note': 'Good walk'});
    });

    test('favorite doc ids are stable and safe', () {
      expect(
        FavoriteItem.docIdFor('story', 'the-lake-at-dawn'),
        'story_the-lake-at-dawn',
      );
      final reflectionId = FavoriteItem.docIdFor(
        'reflection',
        'You do not have to earn rest.',
      );
      expect(reflectionId, startsWith('reflection_'));
      expect(
        FavoriteItem.docIdFor('reflection', 'You do not have to earn rest.'),
        reflectionId,
      );
    });
  });
}
