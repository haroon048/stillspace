import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../data/app_images.dart';
import '../../provider/auth_provider.dart';
import '../../provider/content_provider.dart';
import '../../provider/favorites_provider.dart';
import '../../provider/journal_provider.dart';
import '../../provider/mood_provider.dart';
import '../../services/app_mode.dart';
import '../../services/storage_service.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';

/// 15. User Profile — header, editable preferences, saved summary,
/// sign out (local demo).
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  String _intention = 'Feel calmer every day';
  String _reminderTime = '08:00';
  bool _initialised = false;
  bool _uploadingPhoto = false;

  static const List<String> _intentions = [
    'Feel calmer every day',
    'Sleep more deeply',
    'Read and reflect daily',
    'Less screen, more life',
    'Breathe through stress',
  ];

  static const List<String> _reminderTimes = [
    '06:00',
    '07:00',
    '08:00',
    '09:00',
    '20:00',
    '21:00',
    '22:00',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _initialiseFromUser() {
    final user = context.read<AuthProvider>().user;
    if (user == null || _initialised) return;
    _nameController.text = user.name;
    _intention = _intentions.contains(user.intention)
        ? user.intention
        : _intentions.first;
    _reminderTime = _reminderTimes.contains(user.reminderTime)
        ? user.reminderTime
        : '08:00';
    _initialised = true;
  }

  Future<void> _changePhoto(dynamic user) async {
    final messenger = ScaffoldMessenger.of(context);
    if (!AppConfig.isFirebase) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text(
            'Photo upload needs Firebase Storage, which is not '
            'connected yet (local demo mode).',
          ),
        ),
      );
      return;
    }
    final storage = context.read<StorageService>();
    final auth = context.read<AuthProvider>();
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
    );
    if (picked == null || !mounted) return;
    setState(() => _uploadingPhoto = true);
    try {
      final bytes = await picked.readAsBytes();
      final oldPhoto = user.photoUrl as String;
      final url = await storage.uploadProfilePhoto(
        uid: user.uid as String,
        fileName: picked.name,
        bytes: bytes,
      );
      await auth.updateProfile(user.copyWith(photoUrl: url));
      if (oldPhoto.isNotEmpty) {
        await storage.deleteProfilePhoto(oldPhoto);
      }
      messenger.showSnackBar(
        const SnackBar(content: Text('Profile photo updated.')),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _uploadingPhoto = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final favorites = context.watch<FavoritesProvider>();
    final journal = context.watch<JournalProvider>();
    final content = context.watch<ContentProvider>();
    final mood = context.watch<MoodProvider>();
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Responsive.isDesktop(width);
    _initialiseFromUser();

    if (!auth.isSignedIn) {
      return PageShell(
        currentRoute: AppRoutes.profile,
        children: [
          PageContainer(
            maxWidth: 760,
            child: Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      AppImages.meadow,
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Your profile is waiting',
                    style: AppTheme.heading(30),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    AppConfig.isFirebase
                        ? 'Log in or create a free account to see your '
                              'saved stories, sounds, reflections and '
                              'journal summary here.'
                        : 'Log in or create a free local profile to '
                              'see your saved stories, sounds, '
                              'reflections and journal summary here.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textMuted, height: 1.6),
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      PrimaryButton(
                        label: 'Log in',
                        icon: Icons.login,
                        onPressed: () =>
                            Navigator.of(context).pushNamedAndRemoveUntil(
                              AppRoutes.login,
                              (r) => false,
                            ),
                      ),
                      SecondaryButton(
                        label: 'Create account',
                        onPressed: () =>
                            Navigator.of(context).pushNamedAndRemoveUntil(
                              AppRoutes.signup,
                              (r) => false,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    final user = auth.user!;
    final initials = user.name
        .trim()
        .split(' ')
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w[0].toUpperCase())
        .join();

    final header = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        image: const DecorationImage(
          image: AssetImage(AppImages.sunriseHills),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(isDesktop ? 40 : 28),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: AppColors.deepGreen.withValues(alpha: 0.55),
        ),
        child: Wrap(
          spacing: 24,
          runSpacing: 18,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 44,
                  backgroundColor: AppColors.sand,
                  backgroundImage: user.photoUrl.startsWith('http')
                      ? NetworkImage(user.photoUrl)
                      : null,
                  child: user.photoUrl.startsWith('http')
                      ? null
                      : Text(
                          initials.isEmpty ? 'S' : initials,
                          style: AppTheme.heading(
                            30,
                            color: AppColors.deepGreen,
                          ),
                        ),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: _uploadingPhoto ? null : () => _changePhoto(user),
                  icon: const Icon(Icons.photo_camera_outlined, size: 16),
                  label: Text(
                    _uploadingPhoto ? 'Uploading…' : 'Change photo',
                    style: const TextStyle(fontSize: 13),
                  ),
                  style: TextButton.styleFrom(foregroundColor: AppColors.white),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  user.name,
                  style: AppTheme.heading(34, color: AppColors.white),
                ),
                const SizedBox(height: 6),
                Text(user.email, style: const TextStyle(color: AppColors.sage)),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: AppColors.white.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Text(
                    'Intention: ${user.intention}',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    final stats = Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _StatCard(
          icon: Icons.menu_book_outlined,
          label: 'Saved stories',
          value: '${favorites.storyIds.length}',
          onTap: () => Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(AppRoutes.favorites, (r) => false),
        ),
        _StatCard(
          icon: Icons.graphic_eq,
          label: 'Favorite sounds',
          value: '${favorites.soundIds.length}',
          onTap: () => Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(AppRoutes.sounds, (r) => false),
        ),
        _StatCard(
          icon: Icons.edit_note_outlined,
          label: 'Journal entries',
          value: '${journal.entries.length}',
          onTap: () => Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(AppRoutes.journal, (r) => false),
        ),
        _StatCard(
          icon: Icons.bookmark_border,
          label: 'Saved reflections',
          value: '${favorites.reflections.length}',
          onTap: () => Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(AppRoutes.reflection, (r) => false),
        ),
      ],
    );

    final preferences = Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Preferences', style: AppTheme.heading(26)),
          const SizedBox(height: 6),
          Text(
            AppConfig.isFirebase
                ? 'Saved to your account and synced across devices.'
                : 'Saved on this device (local demo mode). They will '
                      'sync once Firebase is connected.',
            style: const TextStyle(color: AppColors.textMuted, height: 1.5),
          ),
          const SizedBox(height: 22),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Your name',
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 18),
          DropdownButtonFormField<String>(
            initialValue: _intention,
            decoration: const InputDecoration(
              labelText: 'My intention',
              prefixIcon: Icon(Icons.spa_outlined),
            ),
            items: [
              for (final intention in _intentions)
                DropdownMenuItem(value: intention, child: Text(intention)),
            ],
            onChanged: (value) =>
                setState(() => _intention = value ?? _intention),
          ),
          const SizedBox(height: 18),
          DropdownButtonFormField<String>(
            initialValue: _reminderTime,
            decoration: const InputDecoration(
              labelText: 'Daily reflection reminder',
              prefixIcon: Icon(Icons.schedule_outlined),
            ),
            items: [
              for (final time in _reminderTimes)
                DropdownMenuItem(value: time, child: Text(time)),
            ],
            onChanged: (value) =>
                setState(() => _reminderTime = value ?? _reminderTime),
          ),
          const SizedBox(height: 22),
          PrimaryButton(
            label: 'Save preferences',
            icon: Icons.check,
            onPressed: () async {
              try {
                await auth.updateProfile(
                  user.copyWith(
                    name: _nameController.text.trim().isEmpty
                        ? user.name
                        : _nameController.text.trim(),
                    intention: _intention,
                    reminderTime: _reminderTime,
                  ),
                );
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        AppConfig.isFirebase
                            ? 'Preferences saved to your account.'
                            : 'Preferences saved on this device.',
                      ),
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(e.toString())));
                }
              }
            },
          ),
        ],
      ),
    );

    final savedPreview = Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.sage.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Saved items', style: AppTheme.heading(26)),
          const SizedBox(height: 16),
          if (favorites.storyIds.isEmpty &&
              favorites.soundIds.isEmpty &&
              favorites.reflections.isEmpty)
            const Text(
              'Nothing saved yet. Tap the heart on any story or sound, '
              'and it will wait for you here.',
              style: TextStyle(color: AppColors.textMuted, height: 1.55),
            )
          else ...[
            for (final story in content.stories.where(
              (s) => favorites.storyIds.contains(s.id),
            ))
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.menu_book_outlined,
                  color: AppColors.forest,
                ),
                title: Text(story.title),
                subtitle: Text('${story.minutes} min · ${story.category}'),
                trailing: const Icon(Icons.arrow_forward, size: 18),
                onTap: () => Navigator.of(
                  context,
                ).pushNamed(AppRoutes.story, arguments: story.id),
              ),
            for (final sound in content.sounds.where(
              (s) => favorites.soundIds.contains(s.id),
            ))
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.graphic_eq, color: AppColors.forest),
                title: Text(sound.name),
                subtitle: Text(sound.description),
                trailing: const Icon(Icons.arrow_forward, size: 18),
                onTap: () => Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil(AppRoutes.sounds, (r) => false),
              ),
          ],
          const SizedBox(height: 16),
          SecondaryButton(
            label: 'Open all favorites',
            icon: Icons.favorite_border,
            onPressed: () => Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(AppRoutes.favorites, (r) => false),
          ),
        ],
      ),
    );

    return PageShell(
      currentRoute: AppRoutes.profile,
      children: [
        PageContainer(
          maxWidth: 1080,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header,
              const SizedBox(height: 28),
              stats,
              const SizedBox(height: 28),
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: preferences),
                    const SizedBox(width: 28),
                    Expanded(child: savedPreview),
                  ],
                )
              else ...[
                preferences,
                const SizedBox(height: 24),
                savedPreview,
              ],

              const SizedBox(height: 28),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mood check-ins', style: AppTheme.heading(26)),
                    const SizedBox(height: 6),
                    Text(
                      AppConfig.isFirebase
                          ? 'Private to your account. Only you can see '
                                'or delete these.'
                          : 'Kept on this device (local demo mode). '
                                'Only you can see or delete these.',
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (mood.entries.isEmpty)
                      const Text(
                        'No check-ins yet. Use “How are you feeling?” '
                        'on the home screen and your history will '
                        'appear here.',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          height: 1.55,
                        ),
                      )
                    else
                      for (final entry in mood.entries.take(10))
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.spa_outlined,
                            color: AppColors.forest,
                          ),
                          title: Text(
                            entry.mood[0].toUpperCase() +
                                entry.mood.substring(1),
                          ),
                          subtitle: Text(
                            '${entry.createdAt.day}/${entry.createdAt.month}/'
                            '${entry.createdAt.year}'
                            '${entry.note.isEmpty ? '' : ' · ${entry.note}'}',
                          ),
                          trailing: IconButton(
                            tooltip: 'Delete check-in',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () async {
                              await mood.deleteEntry(entry.id);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Check-in deleted.'),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              OutlinedButton.icon(
                onPressed: () async {
                  await auth.signOut();
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        AppConfig.isFirebase
                            ? 'Signed out. Your journal and favorites '
                                  'are saved to your account.'
                            : 'Signed out. Your journal and favorites '
                                  'stay on this device.',
                      ),
                    ),
                  );
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil(AppRoutes.home, (r) => false);
                },
                icon: const Icon(Icons.logout),
                label: const Text('Sign out'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFB85450),
                  side: const BorderSide(color: Color(0xFFE3C6C4)),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          width: 230,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.forest, size: 26),
              const SizedBox(height: 14),
              Text(value, style: AppTheme.heading(32)),
              const SizedBox(height: 4),
              Text(label, style: const TextStyle(color: AppColors.textMuted)),
            ],
          ),
        ),
      ),
    );
  }
}
