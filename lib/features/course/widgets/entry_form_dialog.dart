import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../models/study_entry.dart';

class EntryFormDialog extends StatefulWidget {
  const EntryFormDialog({super.key, this.existing});

  final StudyEntry? existing; // null = إضافة، غير كده = تعديل

  @override
  State<EntryFormDialog> createState() => _EntryFormDialogState();
}

class _EntryFormDialogState extends State<EntryFormDialog> {
  late final TextEditingController _videos;
  late final TextEditingController _learned;
  late final TextEditingController _missing;
  late final TextEditingController _notes;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _videos = TextEditingController(text: '${e?.videos ?? 10}');
    _learned = TextEditingController(text: e?.learned ?? '');
    _missing = TextEditingController(text: e?.missing ?? '');
    _notes = TextEditingController(text: e?.notes ?? '');
  }

  @override
  void dispose() {
    _videos.dispose();
    _learned.dispose();
    _missing.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _save() {
    final count = (int.tryParse(_videos.text.trim()) ?? 10).clamp(1, 200);
    final e = widget.existing;
    Navigator.of(context).pop(StudyEntry(
      id: e?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      date: e?.date ?? DateTime.now(),
      videos: count,
      learned: _learned.text.trim(),
      missing: _missing.text.trim(),
      notes: _notes.text.trim(),
    ));
  }

  Widget _field(TextEditingController c, String label,
      {int lines = 3, TextInputType? type}) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: TextField(
        controller: c,
        minLines: lines,
        maxLines: lines + 2,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          alignLabelWithHint: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.fire),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: AppColors.charcoal,
        title: Text(widget.existing == null
            ? AppStrings.addEntry
            : AppStrings.editEntry),
        content: SizedBox(
          width: 460,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _field(_videos, AppStrings.videosLabel,
                    lines: 1, type: TextInputType.number),
                _field(_learned, AppStrings.learnedLabel),
                _field(_missing, AppStrings.missingLabel),
                _field(_notes, AppStrings.notesLabel),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: _save,
            style: FilledButton.styleFrom(backgroundColor: AppColors.fire),
            child: const Text(AppStrings.save),
          ),
        ],
      ),
    );
  }
}