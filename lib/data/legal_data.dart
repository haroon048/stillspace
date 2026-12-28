import '../model/legal_section.dart';

/// Privacy Policy and Terms text (same copy as the reference version,
/// adjusted for on-device storage in this Flutter Web release).
class LegalData {
  LegalData._();

  static const String updated = '28 December 2026';

  static const String privacyIntro =
      'StillSpace is designed to be calm — including about privacy. '
      'This policy explains, in plain language, what information the '
      'service handles, where it lives, and the choices you have. '
      'In the current frontend release, almost everything stays on '
      'your own device.';

  static const List<LegalSection> privacySections = [
    LegalSection(
      title: '1. What we collect',
      paragraphs: [
        'In the current release, StillSpace does not operate user '
            'accounts on a server and does not upload your personal '
            'content anywhere. The following information is stored '
            'only in your browser, on your device, using local storage:',
      ],
      bullets: [
        'Journal entries you write in My Quiet Journal, including titles, categories and dates.',
        'Favorites you save (stories, sounds and reflections).',
        'Your local profile and preferences if you create one (name, email you typed, intention, reminder time).',
        'Reflection answers you choose to save to your journal.',
      ],
    ),
    LegalSection(
      title: '2. What we do not collect',
      paragraphs: [
        'We do not collect your journal content, reading history, '
            'location, contacts, or device identifiers on any server '
            'in this release. We do not sell personal information, '
            'and we do not use advertising trackers. Nature sounds '
            'are bundled with the app and played locally; listening '
            'activity is not recorded or transmitted.',
      ],
    ),
    LegalSection(
      title: '3. Cookies & local storage',
      paragraphs: [
        'StillSpace uses browser local storage for the on-device '
            'data listed above. This is storage that stays on your '
            'device and exists purely so your journal, favorites and '
            'preferences are still there when you return. Clearing '
            'your browser site data will remove it permanently, so '
            'export anything precious before clearing.',
      ],
    ),
    LegalSection(
      title: '4. Accounts & sync (upcoming)',
      paragraphs: [
        'A future release will offer optional accounts powered by '
            'Firebase Authentication and Firestore, so your journal '
            'and favorites can sync across devices. Sync will be '
            'opt-in: nothing will be uploaded unless you create an '
            'account and choose to enable it. Before that release, '
            'this policy will be updated to describe exactly what is '
            'stored, where, and how to delete it.',
      ],
    ),
    LegalSection(
      title: '5. Your rights & choices',
      paragraphs: ['You are in control of your on-device data at all times:'],
      bullets: [
        'Edit or delete any journal entry inside the app.',
        'Remove favorites at any time with the heart button.',
        'Sign out to remove your local profile from the device.',
        'Clear your browser site data to erase everything StillSpace stored locally.',
      ],
    ),
    LegalSection(
      title: '6. Children',
      paragraphs: [
        'StillSpace is designed for adults and older teenagers. It '
            'is not directed at children under 13, and we do not '
            'knowingly collect personal information from children. '
            'If you believe a child has provided personal information '
            'through a future account feature, contact us and we will '
            'remove it.',
      ],
    ),
    LegalSection(
      title: '7. Changes & contact',
      paragraphs: [
        'If this policy changes — especially when account sync '
            'launches — we will update this page and revise the date '
            'at the top. Questions about privacy are welcome via the '
            'Contact page or hello@stillspace.example. We read every '
            'message.',
      ],
    ),
  ];

  static const String termsIntro =
      'Welcome to StillSpace. By using this website and its '
      'experiences — reading, breathing, sounds, journaling, '
      'reflection, sleep and focus tools — you agree to these '
      'terms. They are written to be read, not endured.';

  static const List<LegalSection> termsSections = [
    LegalSection(
      title: '1. The service',
      paragraphs: [
        'StillSpace provides digital wellness content and tools for '
            'relaxation, mindfulness, journaling, sleep support and '
            'focus. The current release is a frontend experience: '
            'journal entries, favorites and local profiles are stored '
            'in your browser on your device. Optional account-based '
            'sync may be offered in a future release under updated terms.',
      ],
    ),
    LegalSection(
      title: '2. Wellbeing, not medical care',
      paragraphs: [
        'StillSpace is a self-care companion, not a medical device '
            'and not a substitute for professional diagnosis, therapy '
            'or treatment. Breathing, mindfulness and sleep content '
            'is provided for general wellbeing. If you experience '
            'anxiety, depression, insomnia or any health condition, '
            'please consult a qualified professional. If a breathing '
            'exercise ever makes you feel dizzy or uncomfortable, '
            'stop and breathe normally.',
      ],
    ),
    LegalSection(
      title: '3. Your content',
      paragraphs: [
        'Journal entries and reflection answers you create belong '
            'to you. In this release they never leave your device. '
            'You are responsible for backing up anything you wish to '
            'keep, as clearing browser data will remove local content '
            'permanently. When optional sync launches, you will retain '
            'ownership of your content and grant us only the limited '
            'permission needed to store and display it back to you.',
      ],
    ),
    LegalSection(
      title: '4. Acceptable use',
      paragraphs: [
        'To keep StillSpace calm and safe for everyone, you agree not to:',
      ],
      bullets: [
        'Use the service for unlawful purposes or to harass, abuse or harm others.',
        'Attempt to disrupt, overload, reverse-engineer or gain unauthorised access to the service or its infrastructure.',
        'Copy, resell or redistribute StillSpace stories, audio experiences or design assets as your own product.',
        'Misrepresent StillSpace content as medical advice or professional treatment.',
      ],
    ),
    LegalSection(
      title: '5. Intellectual property',
      paragraphs: [
        'The StillSpace name, design, stories, exercises and '
            'original content are protected by copyright and related '
            'rights. Photography is used under licence from its '
            'respective sources, credited in the project. You may '
            'enjoy all content for personal, non-commercial use.',
      ],
    ),
    LegalSection(
      title: '6. Availability & changes',
      paragraphs: [
        'We work to keep StillSpace available and improving, but '
            'the service is provided "as is" without guarantees of '
            'uninterrupted access. Features may change, move or '
            'retire as the product grows — including the planned '
            'move to optional Firebase accounts. Material changes '
            'to these terms will be reflected on this page with a '
            'new date.',
      ],
    ),
    LegalSection(
      title: '7. Liability',
      paragraphs: [
        'To the fullest extent permitted by law, StillSpace is not '
            'liable for indirect or consequential losses arising from '
            'use of the service, including loss of locally stored '
            'journal data. Nothing in these terms limits liability '
            'that cannot legally be limited, and your statutory '
            'consumer rights remain unaffected.',
      ],
    ),
    LegalSection(
      title: '8. Contact',
      paragraphs: [
        'Questions about these terms? Reach us through the Contact '
            'page or at hello@stillspace.example. Thank you for '
            'spending a little of your attention here — we will '
            'always try to return it calmer than we found it.',
      ],
    ),
  ];
}
