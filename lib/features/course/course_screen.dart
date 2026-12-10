import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_strings.dart';
import '../../core/data/json_list_store.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/screen_helper.dart';
import '../../core/widgets/app_background.dart';
import '../../core/widgets/back_pill.dart';
import '../software/models/course_track.dart';
import 'data/course_stores.dart';
import 'models/certificate_item.dart';
import 'models/project_item.dart';
import 'models/study_entry.dart';
import 'widgets/certificate_card.dart';
import 'widgets/certificate_form_dialog.dart';
import 'widgets/course_header.dart';
import 'widgets/course_tabs.dart';
import 'widgets/entry_card.dart';
import 'widgets/entry_form_dialog.dart';
import 'widgets/project_card.dart';
import 'widgets/project_form_dialog.dart';

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key, required this.course});

  final Course course;

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  List<StudyEntry> _entries = []; // الأقدم أولاً
  List<CertificateItem> _certs = [];
  List<ProjectItem> _projects = [];
  int _tab = 0;
  bool _loading = true;

  String get _num => widget.course.number;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final study = await CourseStores.study.load(_num);
    final certs = await CourseStores.certificates.load(_num);
    final projects = await CourseStores.projects.load(_num);
    if (!mounted) return;
    setState(() {
      _entries = study;
      _certs = certs;
      _projects = projects;
      _loading = false;
    });
  }

  // ---------- أدوات مشتركة ----------

  /// لو العنصر موجود (نفس الـ id) بيتبدّل، غير كده بيتضاف
  List<T> _upsert<T>(List<T> list, T item, String Function(T) idOf) {
    final i = list.indexWhere((e) => idOf(e) == idOf(item));
    if (i == -1) return [...list, item];
    return [...list]..[i] = item;
  }

  Future<void> _persist<T>(JsonListStore<T> store, List<T> items) async {
    final ok = await store.save(_num, items);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text(AppStrings.saveFailed)));
    }
  }

  Future<bool> _confirmDelete() async {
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
    return ok == true;
  }

  // ---------- المذاكرة ----------

  Future<void> _editStudy([StudyEntry? existing]) async {
    final r = await showDialog<StudyEntry>(
      context: context,
      builder: (_) => EntryFormDialog(existing: existing),
    );
    if (r == null) return;
    setState(() => _entries = _upsert(_entries, r, (e) => e.id));
    await _persist(CourseStores.study, _entries);
  }

  Future<void> _deleteStudy(StudyEntry item) async {
    if (!await _confirmDelete()) return;
    setState(() => _entries = _entries.where((e) => e.id != item.id).toList());
    await _persist(CourseStores.study, _entries);
  }

  // ---------- الشهادات ----------

  Future<void> _editCert([CertificateItem? existing]) async {
    final r = await showDialog<CertificateItem>(
      context: context,
      builder: (_) => CertificateFormDialog(existing: existing),
    );
    if (r == null) return;
    setState(() => _certs = _upsert(_certs, r, (e) => e.id));
    await _persist(CourseStores.certificates, _certs);
  }

  Future<void> _deleteCert(CertificateItem item) async {
    if (!await _confirmDelete()) return;
    setState(() => _certs = _certs.where((e) => e.id != item.id).toList());
    await _persist(CourseStores.certificates, _certs);
  }

  // ---------- المشاريع ----------

  Future<void> _editProject([ProjectItem? existing]) async {
    final r = await showDialog<ProjectItem>(
      context: context,
      builder: (_) => ProjectFormDialog(existing: existing),
    );
    if (r == null) return;
    setState(() => _projects = _upsert(_projects, r, (e) => e.id));
    await _persist(CourseStores.projects, _projects);
  }

  Future<void> _deleteProject(ProjectItem item) async {
    if (!await _confirmDelete()) return;
    setState(
      () => _projects = _projects.where((e) => e.id != item.id).toList(),
    );
    await _persist(CourseStores.projects, _projects);
  }

  // ---------- الزرار العايم حسب القسم ----------

  void _onAdd() {
    switch (_tab) {
      case 0:
        _editStudy();
      case 1:
        _editCert();
      default:
        _editProject();
    }
  }

  String get _addLabel => switch (_tab) {
    0 => AppStrings.addEntry,
    1 => AppStrings.addCertificate,
    _ => AppStrings.addProject,
  };

  // ---------- بناء الكروت ----------

  List<Widget> _studyCards(double k) {
    final starts = <int>[];
    var running = 1;
    for (final e in _entries) {
      starts.add(running);
      running += e.videos;
    }
    // الأحدث أولاً
    return [
      for (var i = _entries.length - 1; i >= 0; i--)
        EntryCard(
          key: ValueKey(_entries[i].id),
          entry: _entries[i],
          startVideo: starts[i],
          k: k,
          onEdit: () => _editStudy(_entries[i]),
          onDelete: () => _deleteStudy(_entries[i]),
        ),
    ];
  }

  List<Widget> _certCards(double k) => [
    for (final c in _certs.reversed)
      CertificateCard(
        key: ValueKey(c.id),
        item: c,
        k: k,
        onEdit: () => _editCert(c),
        onDelete: () => _deleteCert(c),
      ),
  ];

  List<Widget> _projectCards(double k) => [
    for (final p in _projects.reversed)
      ProjectCard(
        key: ValueKey(p.id),
        item: p,
        k: k,
        onEdit: () => _editProject(p),
        onDelete: () => _deleteProject(p),
      ),
  ];

  Widget _grid(List<Widget> cards, double cardW, String empty, double k) {
    if (cards.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Text(
          empty,
          textAlign: TextAlign.center,
          style: AppTextStyles.entryBody().copyWith(fontSize: 18 * k),
        ).animate().fadeIn(duration: 700.ms),
      );
    }
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: [for (final c in cards) SizedBox(width: cardW, child: c)],
      ),
    );
  }

  Widget _tabContent(double k, double cardW) {
    if (_loading) return const CircularProgressIndicator(color: AppColors.fire);
    return switch (_tab) {
      0 => _grid(_studyCards(k), cardW, AppStrings.emptyEntries, k),
      1 => _grid(_certCards(k), cardW, AppStrings.emptyCerts, k),
      _ => _grid(_projectCards(k), cardW, AppStrings.emptyProjects, k),
    };
  }

  @override
  Widget build(BuildContext context) {
    final totalVideos = _entries.fold<int>(0, (s, e) => s + e.videos);

    return Scaffold(
      backgroundColor: AppColors.charcoal,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _onAdd,
        backgroundColor: AppColors.fire,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: Text(_addLabel),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AppBackground(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, box) {
                final k = ScreenHelper.pageScale(
                  box.maxWidth,
                  box.maxHeight,
                ).clamp(0.8, 1.2);
                final contentW = math.min(box.maxWidth - 32, 900.0);
                final twoCols = contentW >= 640;
                final cardW = twoCols ? (contentW - 16) / 2 : contentW;

                // السكرول هنا طبيعي لأن الكروت هتزيد مع الوقت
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
                          SizedBox(height: 20 * k),
                          CourseTabs(
                            index: _tab,
                            k: k,
                            counts: [
                              _entries.length,
                              _certs.length,
                              _projects.length,
                            ],
                            onChanged: (i) => setState(() => _tab = i),
                          ),
                          SizedBox(height: 24 * k),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: KeyedSubtree(
                              key: ValueKey(_tab),
                              child: _tabContent(k, cardW),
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
