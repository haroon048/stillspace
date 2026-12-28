import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/app_images.dart';
import '../../model/journal_entry.dart';
import '../../provider/journal_provider.dart';
import '../../services/app_mode.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import '../../widgets/section_heading.dart';
import 'components/journal_editor.dart';

/// 7. My Quiet Journal — new entry, categories, search, edit, delete.
class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  String _categoryFilter = 'All';
  String _query = '';
  JournalEntry? _editing;

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  Future<void> _confirmDelete(JournalEntry entry) async {
    final journal = context.read<JournalProvider>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this entry?'),
        content: Text(
          AppConfig.isFirebase
              ? '“${entry.title}” will be deleted from your private '
                    'journal. This cannot be undone.'
              : '“${entry.title}” will be removed from this device. '
                    'This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep it'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFB85450),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await journal.deleteEntry(entry.id);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Entry deleted.')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final journal = context.watch<JournalProvider>();
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Responsive.isDesktop(width);

    final entries = journal.entries.where((entry) {
      final inCategory =
          _categoryFilter == 'All' || entry.category == _categoryFilter;
      final q = _query.trim().toLowerCase();
      final inSearch =
          q.isEmpty ||
          entry.title.toLowerCase().contains(q) ||
          entry.body.toLowerCase().contains(q);
      return inCategory && inSearch;
    }).toList();

    final editor = _editing == null
        ? JournalEditor(
            initialCategory: _categoryFilter == 'All'
                ? 'Daily'
                : _categoryFilter,
            onSave: (title, body, category) async {
              await journal.addEntry(
                title: title,
                body: body,
                category: category,
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppConfig.isFirebase
                          ? 'Entry saved to your private journal.'
                          : 'Entry saved on this device (local demo mode).',
                    ),
                  ),
                );
              }
            },
          )
        : JournalEditor(
            existing: _editing,
            onCancel: () => setState(() => _editing = null),
            onSave: (title, body, category) async {
              await journal.updateEntry(
                _editing!.copyWith(
                  title: title.trim().isEmpty ? 'Untitled entry' : title.trim(),
                  body: body.trim(),
                  category: category,
                ),
              );
              setState(() => _editing = null);
              if (context.mounted) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Entry updated.')));
              }
            },
          );

    final list = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          onChanged: (value) => setState(() => _query = value),
          decoration: const InputDecoration(
            hintText: 'Search your entries…',
            prefixIcon: Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 22),
        if (!journal.loaded)
          const Center(child: CircularProgressIndicator())
        else if (entries.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(34),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.edit_note_outlined,
                  size: 42,
                  color: AppColors.forest,
                ),
                const SizedBox(height: 14),
                Text(
                  journal.entries.isEmpty
                      ? 'Your journal is waiting'
                      : 'Nothing matches that search',
                  style: AppTheme.heading(24),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  journal.entries.isEmpty
                      ? (AppConfig.isFirebase
                            ? 'Write your first entry — gratitude, letting '
                                  'go, or a letter to yourself. It is '
                                  'private to your account.'
                            : 'Write your first entry — gratitude, letting '
                                  'go, or a letter to yourself. It stays '
                                  'on this device (local demo mode).')
                      : 'Try a different word or category.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    height: 1.55,
                  ),
                ),
              ],
            ),
          )
        else
          for (final entry in entries) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.sage.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          entry.category,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.deepGreen,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _formatDate(entry.createdAt),
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Edit entry',
                        icon: const Icon(Icons.edit_outlined, size: 20),
                        color: AppColors.forest,
                        onPressed: () => setState(() => _editing = entry),
                      ),
                      IconButton(
                        tooltip: 'Delete entry',
                        icon: const Icon(Icons.delete_outline, size: 20),
                        color: const Color(0xFFB85450),
                        onPressed: () => _confirmDelete(entry),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(entry.title, style: AppTheme.heading(23)),
                  const SizedBox(height: 8),
                  Text(
                    entry.body,
                    style: const TextStyle(fontSize: 15.5, height: 1.65),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
          ],
      ],
    );

    return PageShell(
      currentRoute: AppRoutes.journal,
      children: [
        Stack(
          children: [
            Image.asset(
              AppImages.writing,
              height: Responsive.isMobile(width) ? 300 : 380,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      AppColors.deepGreen.withValues(alpha: 0.8),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Responsive.pagePadding(width),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 38),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'MY QUIET JOURNAL',
                              style: TextStyle(
                                color: AppColors.sand,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.2,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'A page that never judges',
                              style: AppTheme.heading(
                                Responsive.isMobile(width) ? 34 : 48,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Gratitude, letting go, letters to yourself — '
                              'saved privately on this device.',
                              style: TextStyle(
                                color: Color(0xFFE7EEE3),
                                fontSize: 16,
                                height: 1.55,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        PageContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final category in ['All', ...journalCategories])
                    ChoiceChip(
                      label: Text(category),
                      selected: _categoryFilter == category,
                      showCheckmark: false,
                      labelStyle: TextStyle(
                        color: _categoryFilter == category
                            ? AppColors.white
                            : AppColors.deepGreen,
                        fontWeight: FontWeight.w600,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      onSelected: (_) =>
                          setState(() => _categoryFilter = category),
                    ),
                ],
              ),
              const SizedBox(height: 36),
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: editor),
                    const SizedBox(width: 32),
                    Expanded(flex: 6, child: list),
                  ],
                )
              else ...[
                editor,
                const SizedBox(height: 36),
                const SectionHeading(
                  eyebrow: 'Previous entries',
                  title: 'Your pages so far',
                ),
                const SizedBox(height: 24),
                list,
              ],
            ],
          ),
        ),
      ],
    );
  }
}
