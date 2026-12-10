import '../../../core/data/json_list_store.dart';
import '../models/showcase_item.dart';

class ShowcaseStores {
  ShowcaseStores._();

  /// المخزن عام مش مربوط بكورس، فبنستخدم مفتاح ثابت
  static const String id = 'all';

  static final trainings = JsonListStore<ShowcaseItem>(
    prefix: 'mob_training',
    fromJson: ShowcaseItem.fromJson,
    toJson: (e) => e.toJson(),
  );

  static final projects = JsonListStore<ShowcaseItem>(
    prefix: 'mob_project',
    fromJson: ShowcaseItem.fromJson,
    toJson: (e) => e.toJson(),
  );
}