import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/screen_helper.dart';
import '../../core/widgets/app_background.dart';
import '../../core/widgets/back_pill.dart';
import '../software/models/course_track.dart';
import 'data/study_repository.dart';
import 'models/study_entry.dart';
import 'widgets/course_header.dart';
import 'widgets/entry_card.dart';
import 'widgets/entry_form_dialog.dart';

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key, required this.course});

  final Course course;

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  final _repo = StudyRepository();
  List<StudyEntry> _entries = []; // بالترتيب الزمني (الأقدم أولاً)
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await _repo.load(widget.course.number);
    if (!mounted) return;
    setState(() {
      _entries = data;
      _loading = false;
    });
  }

  Future<void> _persist() => _repo.save(widget.course.number, _entries);

  Future<void> _openForm({StudyEntry? existing}) async {
    final result = await showDialog<StudyEntry>(
      context: context,
      builder: (_) => EntryFormDialog(existing: existing),
    );
    if (result == null) return;
    setState(() {
      _entries = existing == null
          ? [..._entries, result]
          : [for (final e in _entries) e.id == result.id ? result : e];
    });
    await _persist();
  }

  Future<void> _delete(StudyEntry entry) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: AppColors.charcoal,
          title: const Text(AppStrings.deleteConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: FilledButton.styleFrom(backgroundColor: AppColors.fire),
              child: const Text(AppStrings.delete),
            ),
          ],
        ),
      ),
    );
    if (ok != true) return;
    setState(() => _entries = _entries.where((e) => e.id != entry.id).toList());
    await _persist();
  }

  @override
  Widget build(BuildContext context) {
    // رقم أول فيديو في كل دفعة (تراكمي)
    final starts = <int>[];
    var running = 1;
    for (final e in _entries) {
      starts.add(running);
      running += e.videos;
    }
    final totalVideos = running - 1;

    return Scaffold(
      backgroundColor: AppColors.charcoal,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        backgroundColor: AppColors.fire,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text(AppStrings.addEntry),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AppBackground(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, box) {
                final k = ScreenHelper.pageScale(box.maxWidth, box.maxHeight)
                    .clamp(0.8, 1.2);
                final contentW = math.min(box.maxWidth - 32, 900.0);
                final twoCols = contentW >= 640;
                final cardW = twoCols ? (contentW - 16) / 2 : contentW;

                // سكرول هنا طبيعي لأن عدد الدفعات هيزيد مع الوقت
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 64, 16, 100),
                  child: Center(
                    child: SizedBox(
                      width: contentW,
                      child: Column(
                        children: [
                          CourseHeader(
                            course: widget.course,
                            totalVideos: totalVideos,
                            totalEntries: _entries.length,
                            k: k,
                          ),
                          SizedBox(height: 28 * k),
                          if (_loading)
                            const CircularProgressIndicator(color: AppColors.fire)
                          else if (_entries.isEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 40),
                              child: Text(
                                AppStrings.emptyEntries,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.entryBody()
                                    .copyWith(fontSize: 18 * k),
                              ).animate().fadeIn(duration: 700.ms),
                            )
                          else
                            Directionality(
                              textDirection: TextDirection.rtl,
                              child: Wrap(
                                spacing: 16,
                                runSpacing: 16,
                                children: [
                                  // الأحدث أولاً في العرض
                                  for (var i = _entries.length - 1; i >= 0; i--)
                                    SizedBox(
                                      width: cardW,
                                      child: EntryCard(
                                        key: ValueKey(_entries[i].id),
                                        entry: _entries[i],
                                        startVideo: starts[i],
                                        k: k,
                                        onEdit: () => _openForm(existing: _entries[i]),
                                        onDelete: () => _delete(_entries[i]),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(padding: EdgeInsets.all(14), child: BackPill()),
            ),
          ),
        ],
      ),
    );
  }
}