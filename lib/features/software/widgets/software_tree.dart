import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../data/software_tracks.dart';
import 'track_column.dart';
import 'tree_connector.dart';
import 'tree_root.dart';

class SoftwareTree extends StatefulWidget {
  const SoftwareTree({super.key, required this.k, required this.compact});

  final double k;
  final bool compact;

  @override
  State<SoftwareTree> createState() => _SoftwareTreeState();
}

class _SoftwareTreeState extends State<SoftwareTree>
    with SingleTickerProviderStateMixin {
  late final AnimationController _line;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _line = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _timer = Timer(const Duration(milliseconds: 700), () {
      if (mounted) _line.forward();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _line.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final k = widget.k;
    final tracks = SoftwareTracks.all;

    if (widget.compact) {
      return ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Column(
          children: [
            const TreeRoot(size: 120),
            Container(width: 2, height: 28, color: AppColors.fire),
            for (var i = 0; i < tracks.length; i++) ...[
              TrackColumn(track: tracks[i], index: i, k: 1, compact: true),
              const SizedBox(height: 26),
            ],
          ],
        ),
      );
    }

    return SizedBox(
      width: 1100 * k,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TreeRoot(size: 100 * k),
          TreeConnector(progress: _line, height: 56 * k, count: tracks.length),
          // rtl: أول مسار (الأساسيات) على اليمين
          Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < tracks.length; i++)
                  Expanded(child: TrackColumn(track: tracks[i], index: i, k: k)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}