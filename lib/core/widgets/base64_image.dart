import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';

class Base64Image extends StatefulWidget {
  const Base64Image({super.key, required this.data, this.fit = BoxFit.cover});

  final String data;
  final BoxFit fit;

  @override
  State<Base64Image> createState() => _Base64ImageState();
}

class _Base64ImageState extends State<Base64Image> {
  Uint8List? _bytes;

  @override
  void initState() {
    super.initState();
    _decode();
  }

  @override
  void didUpdateWidget(covariant Base64Image old) {
    super.didUpdateWidget(old);
    if (old.data != widget.data) _decode();
  }

  // بنفك التشفير مرة واحدة بس، مش كل ما الـ widget يتبني
  void _decode() {
    try {
      _bytes = base64Decode(widget.data);
    } catch (_) {
      _bytes = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = _bytes;
    if (b == null) return const SizedBox.shrink();
    return Image.memory(b, fit: widget.fit, gaplessPlayback: true);
  }
}