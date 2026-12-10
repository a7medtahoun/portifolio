import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/base64_image.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/image_viewer.dart';
import '../../../core/widgets/link_button.dart';
import '../models/project_item.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.item,
    required this.onEdit,
    required this.onDelete,
    required this.k,
  });

  final ProjectItem item;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final double k;

  @override
  Widget build(BuildContext context) {
    final d = item.date;

    return GlassCard(
      k: k,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (item.imageBase64.isNotEmpty) ...[
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => ImageViewer.show(context, item.imageBase64),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14 * k),
                  child: AspectRatio(
                    aspectRatio: 16 / 10,
                    child: Base64Image(data: item.imageBase64),
                  ),
                ),
              ),
            ),
            SizedBox(height: 12 * k),
          ],
          Row(
            children: [
              Expanded(
                child: Text(item.name,
                    style: AppTextStyles.entryTitle().copyWith(fontSize: 20 * k)),
              ),
              CardActions(onEdit: onEdit, onDelete: onDelete, k: k),
            ],
          ),
          Text('${d.day}/${d.month}/${d.year}',
              style: AppTextStyles.courseNumber().copyWith(fontSize: 12 * k)),
          if (item.repoUrl.isNotEmpty || item.liveUrl.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: 10 * k),
              child: Wrap(
                spacing: 8 * k,
                runSpacing: 8 * k,
                children: [
                  if (item.repoUrl.isNotEmpty)
                    LinkButton(
                      icon: Icons.code_rounded,
                      label: AppStrings.openRepo,
                      url: item.repoUrl,
                      k: k,
                    ),
                  if (item.liveUrl.isNotEmpty)
                    LinkButton(
                      icon: Icons.open_in_new_rounded,
                      label: AppStrings.openLive,
                      url: item.liveUrl,
                      k: k,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}