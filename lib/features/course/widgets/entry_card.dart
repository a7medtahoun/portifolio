import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/study_entry.dart';

class EntryCard extends StatelessWidget {
  const EntryCard({
    super.key,
    required this.entry,
    required this.startVideo,
    required this.onEdit,
    required this.onDelete,
    required this.k,
  });

  final StudyEntry entry;
  final int startVideo; // رقم أول فيديو في الدفعة دي
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final double k;

  String get _date => '${entry.date.day}/${entry.date.month}/${entry.date.year}';

  Widget _section(String label, String text) {
    if (text.trim().isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(top: 10 * k),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.entryLabel().copyWith(fontSize: 14 * k)),
          Text(text, style: AppTextStyles.entryBody().copyWith(fontSize: 16 * k)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final end = startVideo + entry.videos - 1;

    return Container(
      padding: EdgeInsets.all(16 * k),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22 * k),
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [AppColors.brown.withValues(alpha: 0.9), AppColors.charcoal],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
        boxShadow: [
          BoxShadow(color: AppColors.fire.withValues(alpha: 0.15), blurRadius: 20),
        ],
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('فيديو $startVideo – $end',
                      style: AppTextStyles.entryTitle().copyWith(fontSize: 20 * k)),
                ),
                IconButton(
                  onPressed: onEdit,
                  tooltip: AppStrings.editEntry,
                  icon: Icon(Icons.edit_rounded, color: AppColors.tan, size: 20 * k),
                ),
                IconButton(
                  onPressed: onDelete,
                  tooltip: AppStrings.delete,
                  icon: Icon(Icons.delete_outline_rounded,
                      color: AppColors.fire, size: 20 * k),
                ),
              ],
            ),
            Text(_date,
                style: AppTextStyles.courseNumber().copyWith(fontSize: 12 * k)),
            _section(AppStrings.learnedLabel, entry.learned),
            _section(AppStrings.missingLabel, entry.missing),
            _section(AppStrings.notesLabel, entry.notes),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.15, end: 0);
  }
}