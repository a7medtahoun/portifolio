import '../../../core/data/json_list_store.dart';
import '../models/log_entry.dart';

class DeenStores {
  DeenStores._();

  static const String id = 'all';

  static JsonListStore<LogEntry> _make(String prefix) => JsonListStore<LogEntry>(
        prefix: prefix,
        fromJson: LogEntry.fromJson,
        toJson: (e) => e.toJson(),
      );

  static final salawat = _make('deen_salawat');
  static final istighfar = _make('deen_istighfar');
  static final baqarah = _make('deen_baqarah');
  static final ramadan = _make('deen_ramadan');
}