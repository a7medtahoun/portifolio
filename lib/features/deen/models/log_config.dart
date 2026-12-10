import 'package:flutter/material.dart';
import '../../../core/data/json_list_store.dart';
import 'log_entry.dart';

/// counter: الرقم عدد يتجمع (تسبيح، أوراد). index: الرقم ترتيب (رقم محاضرة)
enum LogMode { counter, sequence }

class LogConfig {
  LogConfig({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.store,
    required this.addLabel,
    required this.editLabel,
    required this.amountLabel,
    required this.emptyText,
    required this.titleOf,
    this.mode = LogMode.counter,
    this.defaultAmount = 1,
    this.quickAmounts = const [],
    this.kinds = const [],
    this.quote,
    this.target,
    this.progressKind = 0,
    this.progressLabel = 'الإنجاز',
    this.lastLabel = 'آخر رقم',
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final JsonListStore<LogEntry> store;
  final String addLabel;
  final String editLabel;
  final String amountLabel;
  final String emptyText;
  final String Function(int amount) titleOf;
  final LogMode mode;
  final int defaultAmount;
  final List<int> quickAmounts;
  final List<String> kinds;
  final String? quote;
  final int? target; // الهدف الكلي لشريط التقدم
  final int progressKind; // أي نوع يتحسب في التقدم
  final String progressLabel;
  final String lastLabel;
}