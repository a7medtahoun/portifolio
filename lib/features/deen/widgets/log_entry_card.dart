import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/glass_card.dart';
import '../models/log_config.dart';
import '../models/log_entry.dart';
import 'star_badge.dart';

class LogEntryCard extends StatelessWidget {
  const LogEntryCard({
    super.key,
    required this.entry,
    required this.config,
    required this.onEdit,
    required this.onDelete,
    required this.k,
  });

  final LogEntry entry;
  final LogConfig config;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final double k;

  Widget _kindChip(String text) => Container(
        padding: EdgeInsets.symmetric(horizontal: 10 * k, vertical: 2 * k),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: AppColors.tan.withValues(alpha: 0.7)),
          color: AppColors.tan.withValues(alpha: 0.12),
        ),
        child: Text(text, style: AppTextStyles.entryTitle().copyWith(fontSize: 13 * k)),
      );

  @override
  Widget build(BuildContext context) {
    final d = entry.date;
    final hasKind = entry.kind >= 0 && entry.kind < config.kinds.length;

    return Container(
      padding: EdgeInsets.all(14 * k),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18 * k),
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            AppColors.darkRed.withValues(alpha: 0.28),
            AppColors.charcoal.withValues(alpha: 0.85),
          ],
        ),
        border: Border.all(color: AppColors.tan.withValues(alpha: 0.3)),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StarBadge(
              size: 62 * k,
              child: Text('${entry.amount}',
                  style: AppTextStyles.courseNumber()
                      .copyWith(color: Colors.white, fontSize: 20 * k)),
            ),
            SizedBox(width: 12 * k),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 4 * k),
                  Text(config.titleOf(entry.amount),
                      style: AppTextStyles.entryTitle().copyWith(fontSize: 18 * k)),
                  SizedBox(height: 6 * k),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (hasKind) _kindChip(config.kinds[entry.kind]),
                      Text('${d.day}/${d.month}/${d.year}',
                          style: AppTextStyles.courseNumber().copyWith(fontSize: 12 * k)),
                    ],
                  ),
                  if (entry.note.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 8 * k),
                      child: Text(entry.note,
                          style: AppTextStyles.entryBody().copyWith(fontSize: 15 * k)),
                    ),
                ],
              ),
            ),
            CardActions(onEdit: onEdit, onDelete: onDelete, k: k),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 450.ms).slideY(begin: 0.12, end: 0);
  }
}