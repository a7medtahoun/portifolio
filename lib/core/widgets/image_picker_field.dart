import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import 'base64_image.dart';

class ImagePickerField extends StatelessWidget {
  const ImagePickerField({
    super.key,
    required this.imageBase64,
    required this.onChanged,
    required this.label,
  });

  final String imageBase64;
  final ValueChanged<String> onChanged;
  final String label;

  static const int _maxBytes = 800 * 1024;

  Future<void> _pick(BuildContext context) async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1000,
      imageQuality: 72,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (bytes.length > _maxBytes) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.imageTooBig)),
        );
      }
      return;
    }
    onChanged(base64Encode(bytes));
  }

  @override
  Widget build(BuildContext context) {
    final has = imageBase64.isNotEmpty;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _pick(context),
        child: Container(
          height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.fire.withValues(alpha: 0.6)),
            color: Colors.black.withValues(alpha: 0.25),
          ),
          clipBehavior: Clip.antiAlias,
          child: has
              ? Stack(
                  fit: StackFit.expand,
                  children: [
                    Base64Image(data: imageBase64),
                    Positioned(
                      top: 4,
                      left: 4,
                      child: IconButton.filled(
                        onPressed: () => onChanged(''),
                        style: IconButton.styleFrom(backgroundColor: Colors.black54),
                        icon: const Icon(Icons.close_rounded, size: 18),
                      ),
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_photo_alternate_rounded,
                        color: AppColors.tan, size: 36),
                    const SizedBox(height: 8),
                    Text(label),
                    const Text(AppStrings.pickImage,
                        style: TextStyle(color: Colors.white54, fontSize: 12)),
                  ],
                ),
        ),
      ),
    );
  }
}