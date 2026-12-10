import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/confirm_delete.dart';
import '../../core/widgets/page_shell.dart';
import 'data/deen_stores.dart';
import 'models/log_config.dart';
import 'models/log_entry.dart';
import 'widgets/deen_background.dart';
import 'widgets/log_entry_card.dart';
import 'widgets/log_form_dialog.dart';
import 'widgets/log_stats.dart';
import 'widgets/ornament_divider.dart';

class LogScreen extends StatefulWidget {
  const LogScreen({super.key, required this.config});

  final LogConfig config;

  @override
  State<LogScreen> createState() => _LogScreenState();
}

class _LogScreenState extends State<LogScreen> {
  List<LogEntry> _items = [];
  bool _loading = true;

  LogConfig get _c => widget.config;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await _c.store.load(DeenStores.id);
    if (!mounted) return;
    setState(() {
      _items = data;
      _loading = false;
    });
  }

  Future<void> _persist() async {
    final ok = await _c.store.save(DeenStores.id, _items);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.saveFailed)),
      );
    }
  }

  /// للمحاضرات: الرقم الافتراضي = آخر رقم + 1
  int get _nextDefault {
    if (_c.mode != LogMode.sequence) return _c.defaultAmount;
    final last = _items.fold<int>(0, (m, e) => e.amount > m ? e.amount : m);
    return last + 1;
  }

  Future<void> _edit([LogEntry? existing]) async {
    final r = await showDialog<LogEntry>(
      context: context,
      builder: (_) => LogFormDialog(
        config: _c,
        defaultAmount: _nextDefault,
        existing: existing,
      ),
    );
    if (r == null || !mounted) return;
    setState(() {
      final i = _items.indexWhere((e) => e.id == r.id);
      _items = i == -1 ? [..._items, r] : ([..._items]..[i] = r);
    });
    await _persist();
  }

  Future<void> _delete(LogEntry item) async {
    if (!await ConfirmDelete.show(context) || !mounted) return;
    setState(() => _items = _items.where((e) => e.id != item.id).toList());
    await _persist();
  }

  // الأحدث أولاً (بالتاريخ، وعند التساوي بترتيب الإضافة)
  List<LogEntry> get _sorted => [..._items]..sort((a, b) {
        final c = b.date.compareTo(a.date);
        return c != 0 ? c : b.id.compareTo(a.id);
      });

  Widget _header(double k) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(12 * k),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.tan.withValues(alpha: 0.7), width: 1.4),
            color: Colors.black.withValues(alpha: 0.3),
          ),
          child: Icon(_c.icon, color: AppColors.tan, size: 30 * k),
        ),
        SizedBox(height: 10 * k),
        Text(
          _c.title,
          textAlign: TextAlign.center,
          style: AppTextStyles.pageTitle().copyWith(
            fontSize: 38 * k,
            shadows: [Shadow(color: AppColors.tan.withValues(alpha: 0.5), blurRadius: 20)],
          ),
        ),
        SizedBox(height: 2 * k),
        Text(_c.subtitle,
            style: AppTextStyles.cardSubtitle().copyWith(fontSize: 16 * k)),
        SizedBox(height: 10 * k),
        const OrnamentDivider(width: 150),
      ],
    ).animate().fadeIn(duration: 700.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _quote(double k) {
    return Padding(
      padding: EdgeInsets.only(top: 16 * k),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 18 * k, vertical: 12 * k),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20 * k),
            color: Colors.black.withValues(alpha: 0.25),
            border: Border.all(color: AppColors.tan.withValues(alpha: 0.35)),
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              _c.quote!,
              textAlign: TextAlign.center,
              style: AppTextStyles.verse().copyWith(fontSize: 18 * k, height: 2),
            ),
          ),
        ).animate(delay: 300.ms).fadeIn(duration: 700.ms),
      ),
    );
  }

  Widget _list(double k, double contentW) {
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
          for (final e in _sorted)
            SizedBox(
              width: cardW,
              child: LogEntryCard(
                key: ValueKey(e.id),
                entry: e,
                config: _c,
                k: k,
                onEdit: () => _edit(e),
                onDelete: () => _delete(e),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      background: const DeenBackground(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(),
        backgroundColor: AppColors.fire,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: Text(_c.addLabel),
      ),
      builder: (context, k, contentW) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _header(k),
          if (_c.quote != null) _quote(k),
          SizedBox(height: 22 * k),
          LogStats(config: _c, items: _items, k: k),
          SizedBox(height: 26 * k),
          _list(k, contentW),
        ],
      ),
    );
  }
}