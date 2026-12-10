import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/confirm_delete.dart';
import '../../core/widgets/page_shell.dart';
import '../../core/constants/app_strings.dart';
import 'data/showcase_stores.dart';
import 'models/showcase_config.dart';
import 'models/showcase_item.dart';
import 'widgets/showcase_card.dart';
import 'widgets/showcase_form_dialog.dart';

class ShowcaseScreen extends StatefulWidget {
  const ShowcaseScreen({super.key, required this.config});

  final ShowcaseConfig config;

  @override
  State<ShowcaseScreen> createState() => _ShowcaseScreenState();
}

class _ShowcaseScreenState extends State<ShowcaseScreen> {
  List<ShowcaseItem> _items = []; // الأقدم أولاً
  bool _loading = true;

  ShowcaseConfig get _c => widget.config;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await _c.store.load(ShowcaseStores.id);
    if (!mounted) return;
    setState(() {
      _items = data;
      _loading = false;
    });
  }

  Future<void> _persist() async {
    final ok = await _c.store.save(ShowcaseStores.id, _items);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.saveFailed)),
      );
    }
  }

  Future<void> _edit([ShowcaseItem? existing]) async {
    final r = await showDialog<ShowcaseItem>(
      context: context,
      builder: (_) => ShowcaseFormDialog(config: _c, existing: existing),
    );
    if (r == null || !mounted) return;
    setState(() {
      final i = _items.indexWhere((e) => e.id == r.id);
      _items = i == -1 ? [..._items, r] : ([..._items]..[i] = r);
    });
    await _persist();
  }

  Future<void> _delete(ShowcaseItem item) async {
    if (!await ConfirmDelete.show(context) || !mounted) return;
    setState(() => _items = _items.where((e) => e.id != item.id).toList());
    await _persist();
  }

  Widget _header(double k) {
    return Column(
      children: [
        Icon(_c.icon, color: AppColors.tan, size: 34 * k),
        SizedBox(height: 6 * k),
        Text(_c.title, style: AppTextStyles.pageTitle().copyWith(fontSize: 42 * k)),
        SizedBox(height: 8 * k),
        Container(
          height: 2,
          width: 90 * k,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [AppColors.fire, AppColors.tan]),
          ),
        ),
      ],
    ).animate().fadeIn(duration: 700.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _content(double k, double contentW) {
    if (_loading) return const CircularProgressIndicator(color: AppColors.fire);

    if (_items.isEmpty) {
      return Text(
        _c.emptyText,
        textAlign: TextAlign.center,
        style: AppTextStyles.entryBody().copyWith(fontSize: 18 * k),
      ).animate().fadeIn(duration: 700.ms);
    }

    final cardW = contentW >= 640 ? (contentW - 16) / 2 : contentW;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: [
          // الأحدث أولاً
          for (final item in _items.reversed)
            SizedBox(
              width: cardW,
              child: ShowcaseCard(
                key: ValueKey(item.id),
                item: item,
                k: k,
                onEdit: () => _edit(item),
                onDelete: () => _delete(item),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(),
        backgroundColor: AppColors.fire,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: Text(_c.addLabel),
      ),
      builder: (context, k, contentW) => Column(
        children: [
          _header(k),
          SizedBox(height: 26 * k),
          _content(k, contentW),
        ],
      ),
    );
  }
}