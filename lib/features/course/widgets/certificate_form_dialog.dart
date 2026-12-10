import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/link_helper.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/image_picker_field.dart';
import '../models/certificate_item.dart';

class CertificateFormDialog extends StatefulWidget {
  const CertificateFormDialog({super.key, this.existing});

  final CertificateItem? existing;

  @override
  State<CertificateFormDialog> createState() => _CertificateFormDialogState();
}

class _CertificateFormDialogState extends State<CertificateFormDialog> {
  late final TextEditingController _name;
  late final TextEditingController _linkedin;
  late String _image;
  bool _nameError = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _name = TextEditingController(text: e?.name ?? '');
    _linkedin = TextEditingController(text: e?.linkedinUrl ?? '');
    _image = e?.imageBase64 ?? '';
  }

  @override
  void dispose() {
    _name.dispose();
    _linkedin.dispose();
    super.dispose();
  }

  void _save() {
    if (_name.text.trim().isEmpty) {
      setState(() => _nameError = true);
      return;
    }
    final e = widget.existing;
    Navigator.of(context).pop(CertificateItem(
      id: e?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      date: e?.date ?? DateTime.now(),
      name: _name.text.trim(),
      imageBase64: _image,
      linkedinUrl: LinkHelper.normalize(_linkedin.text),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: AppColors.charcoal,
        title: Text(widget.existing == null
            ? AppStrings.addCertificate
            : AppStrings.editCertificate),
        content: SizedBox(
          width: 460,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ImagePickerField(
                  imageBase64: _image,
                  label: AppStrings.certImage,
                  onChanged: (v) => setState(() => _image = v),
                ),
                AppTextField(
                  controller: _name,
                  label: AppStrings.certName,
                  errorText: _nameError ? AppStrings.nameRequired : null,
                ),
                AppTextField(
                  controller: _linkedin,
                  label: AppStrings.linkedinLabel,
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