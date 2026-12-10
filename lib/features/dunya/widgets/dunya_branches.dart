import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_strings.dart';
import '../models/branch_data.dart';
import 'branch_connector.dart';
import 'branch_node.dart';

class DunyaBranches extends StatefulWidget {
  const DunyaBranches({super.key, required this.onSelect, required this.k});

  final ValueChanged<BranchData> onSelect;
  final double k;

  @override
  State<DunyaBranches> createState() => _DunyaBranchesState();
}

class _DunyaBranchesState extends State<DunyaBranches>
    with SingleTickerProviderStateMixin {
  static const List<BranchData> _branches = [
    BranchData(
      title: AppStrings.softwareTitle,
      subtitle: AppStrings.softwareSub,
      description: AppStrings.softwareDesc,
      icon: Icons.code_rounded,
    ),
    BranchData(
      title: AppStrings.mobileTitle,
      subtitle: AppStrings.mobileSub,
      description: AppStrings.mobileDesc,
      icon: Icons.phone_iphone_rounded,
    ),
  ];

  late final AnimationController _line;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _line = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    // الخيط ينزل بعد ما البيتين يخلصوا ظهور
    _timer = Timer(const Duration(milliseconds: 2600), () {
      if (mounted) _line.forward();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _line.dispose();
    super.dispose();
  }

  Widget _node(int i) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8 * widget.k),
        child: BranchNode(
          data: _branches[i],
          k: widget.k,
          onTap: () => widget.onSelect(_branches[i]),
        )
            .animate(delay: (3900 + i * 250).ms)
            .fadeIn(duration: 700.ms)
            .slideY(begin: 0.25, end: 0, duration: 700.ms, curve: Curves.easeOutCubic),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final width = math.min(box.maxWidth, 760.0);

        return SizedBox(
          width: width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BranchConnector(progress: _line, height: 76 * widget.k),
              // rtl: هندسة البرمجيات على اليمين وتطوير الموبايل على الشمال
              Directionality(
                textDirection: TextDirection.rtl,
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [_node(0), _node(1)],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}