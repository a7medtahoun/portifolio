import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/log_config.dart';
import '../models/log_entry.dart';

class LogStats extends StatelessWidget {
  const LogStats({
    super.key,
    required this.config,
    required this.items,
    required this.k,
  });

  final LogConfig config;
  final List<LogEntry> items;
  final double k;

  /// أيام متتالية. لو لسه ما سجلتش النهاردة، العدّ بيبدأ من امبارح فالسلسلة متتكسرش
  static int streakOf(List<LogEntry> items) {
    final days = {for (final e in items) DateUtils.dateOnly(e.date)};
    var d = DateUtils.dateOnly(DateTime.now());
    if (!days.contains(d)) d = DateUtils.addDaysToDate(d, -1);
    var n = 0;
    while (days.contains(d)) {
      n++;
      d = DateUtils.addDaysToDate(d, -1);
    }
    return n;
  }

  Widget _medal(String value, String label) {
    final s = 92 * k;
    return Container(
      width: s,
      height: s,
      padding: EdgeInsets.all(10 * k),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black.withValues(alpha: 0.3),
        border: Border.all(color: AppColors.tan.withValues(alpha: 0.6), width: 1.4),
        boxShadow: [
          BoxShadow(color: AppColors.tan.withValues(alpha: 0.15), blurRadius: 18),
        ],
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(value,
                style: AppTextStyles.courseNumber()
                    .copyWith(color: Colors.white, fontSize: 24 * k)),
            Text(label, style: AppTextStyles.entryLabel().copyWith(fontSize: 12 * k)),
          ],
        ),
      ),
    );
  }

  Widget _progress(int done, double p) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 520),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${config.progressLabel}: $done / ${config.target} ورد',
                    style: AppTextStyles.entryBody().copyWith(fontSize: 15 * k)),
                Text('${(p * 100).round()}%',
                    style: AppTextStyles.courseNumber().copyWith(fontSize: 14 * k)),
              ],
            ),
            SizedBox(height: 6 * k),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 10 * k,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(color: Colors.white.withValues(alpha: 0.1)),
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: p),
                      duration: const Duration(milliseconds: 900),
                      curve: Curves.easeOutCubic,
                      builder: (_, v, __) => Align(
                        alignment: Alignment.centerRight,
                        child: FractionallySizedBox(
                          widthFactor: v,
                          child: const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                  colors: [AppColors.tan, AppColors.fire]),
                            ),
                            child: SizedBox.expand(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final today = DateUtils.dateOnly(DateTime.now());
    final streak = streakOf(items);
    final isCounter = config.mode == LogMode.counter;

    final total = items.fold<int>(0, (s, e) => s + e.amount);
    final todaySum = items
        .where((e) => DateUtils.isSameDay(e.date, today))
        .fold<int>(0, (s, e) => s + e.amount);
    final last = items.fold<int>(0, (m, e) => e.amount > m ? e.amount : m);

    final medals = isCounter
        ? [
            _medal('$todaySum', AppStrings.statToday),
            _medal('$total', AppStrings.statTotal),
            _medal('$streak', AppStrings.statStreak),
          ]
        : [
            _medal('$last', config.lastLabel),
            _medal('${items.length}', AppStrings.statCount),
            _medal('$streak', AppStrings.statStreak),
          ];

    final target = config.target;
    Widget? progress;
    if (target != null && target > 0) {
      final done = items
          .where((e) => e.kind == config.progressKind)
          .fold<int>(0, (s, e) => s + e.amount);
      progress = _progress(done, (done / target).clamp(0.0, 1.0));
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Directionality(
          textDirection: TextDirection.rtl,
          child: Wrap(
            spacing: 14 * k,
            runSpacing: 12 * k,
            alignment: WrapAlignment.center,
            children: medals,
          ),
        ),
        if (progress != null) ...[
          SizedBox(height: 18 * k),
          Directionality(textDirection: TextDirection.rtl, child: progress),
        ],
      ],
    );
  }
}