import 'package:flutter/material.dart';
import '../models/log_config.dart';
import 'deen_stores.dart';

class DeenConfigs {
  DeenConfigs._();

  static String _pages(int n) => n.isEven ? '${n ~/ 2}' : '${n / 2}';

  static final salawat = LogConfig(
    title: 'الصلاة على النبي',
    subtitle: 'الصيغة الإبراهيمية',
    icon: Icons.favorite_rounded,
    store: DeenStores.salawat,
    addLabel: 'إضافة صلاة على النبي',
    editLabel: 'تعديل العدد',
    amountLabel: 'العدد',
    emptyText: 'لسه ما سجلتش حاجة. اللهم صلِّ وسلِّم على نبينا محمد',
    quote:
        'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ، كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ، إِنَّكَ حَمِيدٌ مَجِيدٌ، اللَّهُمَّ بَارِكْ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ، كَمَا بَارَكْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ، إِنَّكَ حَمِيدٌ مَجِيدٌ',
    defaultAmount: 100,
    quickAmounts: const [33, 100, 500, 1000],
    titleOf: (n) => '$n مرة',
  );

  static final istighfar = LogConfig(
    title: 'الاستغفار',
    subtitle: 'أستغفر الله',
    icon: Icons.spa_rounded,
    store: DeenStores.istighfar,
    addLabel: 'إضافة استغفار',
    editLabel: 'تعديل العدد',
    amountLabel: 'العدد',
    emptyText: 'لسه ما سجلتش حاجة. أستغفر الله وأتوب إليه',
    quote:
        'أَسْتَغْفِرُ اللهَ العَظِيمَ الَّذِي لَا إِلَهَ إِلَّا هُوَ الحَيَّ القَيُّومَ وَأَتُوبُ إِلَيْهِ',
    defaultAmount: 100,
    quickAmounts: const [33, 100, 500, 1000],
    titleOf: (n) => '$n مرة',
  );

  static final baqarah = LogConfig(
    title: 'حفظ سورة البقرة',
    subtitle: 'ورد الحفظ والمراجعة',
    icon: Icons.menu_book_rounded,
    store: DeenStores.baqarah,
    addLabel: 'إضافة ورد',
    editLabel: 'تعديل الورد',
    amountLabel: 'عدد الأوراد (الورد = نص صفحة)',
    emptyText: 'لسه ما سجلتش ورد. ابدأ بأول نص صفحة بإذن الله',
    quote:
        'اقْرَءُوا سُورَةَ الْبَقَرَةِ فَإِنَّ أَخْذَهَا بَرَكَةٌ وَتَرْكَهَا حَسْرَةٌ وَلَا تَسْتَطِيعُهَا الْبَطَلَةُ',
    defaultAmount: 1,
    quickAmounts: const [1, 2, 4],
    kinds: const ['حفظ جديد', 'مراجعة'],
    target: 96, // تقريباً 48 صفحة × 2، عدّله لو عاوز
    progressKind: 0,
    progressLabel: 'المحفوظ',
    titleOf: (n) => n == 1 ? 'ورد (نص صفحة)' : '$n أوراد (${_pages(n)} صفحة)',
  );

  static final ramadan = LogConfig(
    title: 'الاستعداد لرمضان',
    subtitle: 'الشيخ أمجد سمير',
    icon: Icons.headphones_rounded,
    store: DeenStores.ramadan,
    addLabel: 'إضافة محاضرة',
    editLabel: 'تعديل المحاضرة',
    amountLabel: 'رقم المحاضرة',
    emptyText: 'لسه ما سجلتش محاضرات. ابدأ بأول محاضرة',
    mode: LogMode.sequence,
    kinds: const ['حضرت', 'راجعت'],
    lastLabel: 'آخر محاضرة',
    titleOf: (n) => 'المحاضرة $n',
  );
}