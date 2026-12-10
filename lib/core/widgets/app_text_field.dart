import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.lines = 1,
    this.ltr = false,
    this.errorText,
  });

  final TextEditingController controller;
  final String label;
  final int lines;
  final bool ltr; // للروابط
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: TextField(
        controller: controller,
        minLines: lines,
        maxLines: lines == 1 ? 1 : lines + 2,
        textDirection: ltr ? TextDirection.ltr : null,
        keyboardType: ltr ? TextInputType.url : TextInputType.multiline,
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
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
}