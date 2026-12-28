import 'package:flutter/material.dart';

import '../../../model/journal_entry.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/app_buttons.dart';

const List<String> journalCategories = [
  'Daily',
  'Gratitude',
  'Let It Go',
  'Letters to Myself',
  'Reflection',
];

/// Editor for a new entry, or for editing an existing one.
class JournalEditor extends StatefulWidget {
  final JournalEntry? existing;
  final String initialCategory;
  final void Function(String title, String body, String category) onSave;
  final VoidCallback? onCancel;

  const JournalEditor({
    super.key,
    this.existing,
    this.initialCategory = 'Daily',
    required this.onSave,
    this.onCancel,
  });

  @override
  State<JournalEditor> createState() => _JournalEditorState();
}

class _JournalEditorState extends State<JournalEditor> {
  late final TextEditingController _title;
  late final TextEditingController _body;
  late String _category;
  String? _error;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.existing?.title ?? '');
    _body = TextEditingController(text: widget.existing?.body ?? '');
    _category = widget.existing?.category ?? widget.initialCategory;
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  String get _prompt {
    switch (_category) {
      case 'Gratitude':
        return 'Today I am grateful for…';
      case 'Let It Go':
        return 'Write it down, then let it rest here…';
      case 'Letters to Myself':
        return 'Dear future me…';
      case 'Reflection':
        return 'What did today teach me?';
      default:
        return 'Write freely. No one is grading this.';
    }
  }

  void _save() {
    if (_body.text.trim().isEmpty) {
      setState(
        () => _error = 'Write a few words first — even one line counts.',
      );
      return;
    }
    widget.onSave(_title.text, _body.text, _category);
    if (widget.existing == null) {
      _title.clear();
      _body.clear();
    }
    setState(() => _error = null);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.existing == null ? 'New entry' : 'Edit entry',
            style: AppTheme.heading(24),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final category in journalCategories)
                ChoiceChip(
                  label: Text(category),
                  selected: _category == category,
                  showCheckmark: false,
                  labelStyle: TextStyle(
                    color: _category == category
                        ? AppColors.white
                        : AppColors.deepGreen,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => setState(() => _category = category),
                ),
            ],
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _title,
            decoration: const InputDecoration(
              hintText: 'Title (optional)',
              prefixIcon: Icon(Icons.title_outlined),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _body,
            minLines: 6,
            maxLines: 12,
            decoration: InputDecoration(hintText: _prompt),
          ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            Text(_error!, style: const TextStyle(color: Color(0xFFB85450))),
          ],
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              PrimaryButton(
                label: widget.existing == null ? 'Save entry' : 'Save changes',
                icon: Icons.check,
                onPressed: _save,
              ),
              if (widget.onCancel != null)
                SecondaryButton(label: 'Cancel', onPressed: widget.onCancel),
            ],
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Icon(Icons.lock_outline, size: 16, color: AppColors.textMuted),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Saved on this device only. Nothing is uploaded in '
                  'this phase — cloud sync arrives with Firebase.',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
