import 'package:flutter/material.dart';
import 'base64_image.dart';

class ImageViewer {
  ImageViewer._();

  /// بيعرض الصورة بحجم كبير، وتقدر تكبّرها بالإصبعين أو بعجلة الماوس
  static void show(BuildContext context, String base64) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.black87,
        insetPadding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            InteractiveViewer(
              child: Base64Image(data: base64, fit: BoxFit.contain),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: IconButton(
                onPressed: () => Navigator.of(ctx).pop(),
                icon: const Icon(Icons.close_rounded, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}