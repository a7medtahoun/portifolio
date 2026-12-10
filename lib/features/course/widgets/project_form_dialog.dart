import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/link_helper.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/image_picker_field.dart';
import '../models/project_item.dart';

class ProjectFormDialog extends StatefulWidget {
  const ProjectFormDialog({super.key, this.existing});

  final ProjectItem? existing;

  @override
  State<ProjectFormDialog> createState() => _ProjectFormDialogState();
}

class _ProjectFormDialogState extends State<ProjectFormDialog> {
  late final TextEditingController _name;
  late final TextEditingController _repo;
  late final TextEditingController _live;
  late String _image;
  bool _nameError = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _name = TextEditingController(text: e?.name ?? '');
    _repo = TextEditingController(text: e?.repoUrl ?? '');
    _live = TextEditingController(text: e?.liveUrl ?? '');
    _image = e?.imageBase64 ?? '';
  }

  @override
  void dispose() {
    _name.dispose();
    _repo.dispose();
    _live.dispose();
    super.dispose();
  }

  void _save() {
    if (_name.text.trim().isEmpty) {
      setState(() => _nameError = true);
      return;
    }
    final e = widget.existing;
    Navigator.of(context).pop(ProjectItem(
      id: e?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      date: e?.date ?? DateTime.now(),
      name: _name.text.trim(),
      imageBase64: _image,
      repoUrl: LinkHelper.normalize(_repo.text),
      liveUrl: LinkHelper.normalize(_live.text),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: AppColors.charcoal,
        title: Text(widget.existing == null
            ? AppStrings.addProject
            : AppStrings.editProject),
        content: SizedBox(
          width: 460,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ImagePickerField(
                  imageBase64: _image,
                  label: AppStrings.projectImage,
                  onChanged: (v) => setState(() => _image = v),
                ),
                AppTextField(
                  controller: _name,
                  label: AppStrings.projectName,
                  errorText: _nameError ? AppStrings.nameRequired : null,
                ),
                AppTextField(
                  controller: _repo,
                  label: AppStrings.repoLabel,
                  ltr: true,
                ),
                AppTextField(
                  controller: _live,
                  label: AppStrings.liveLabel,
                  ltr: true,
                ),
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