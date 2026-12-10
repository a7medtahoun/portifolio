import '../../../core/data/json_list_store.dart';
import '../models/certificate_item.dart';
import '../models/project_item.dart';
import '../models/study_entry.dart';

/// المكان الوحيد اللي بيعرف إزاي البيانات بتتخزن
class CourseStores {
  CourseStores._();

  static final study = JsonListStore<StudyEntry>(
    prefix: 'study',
    fromJson: StudyEntry.fromJson,
    toJson: (e) => e.toJson(),
  );

  static final certificates = JsonListStore<CertificateItem>(
    prefix: 'cert',
    fromJson: CertificateItem.fromJson,
    toJson: (e) => e.toJson(),
  );

  static final projects = JsonListStore<ProjectItem>(
    prefix: 'proj',
    fromJson: ProjectItem.fromJson,
    toJson: (e) => e.toJson(),
  );
}