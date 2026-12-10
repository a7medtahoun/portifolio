import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_text_field.dart';
import '../models/log_config.dart';
import '../models/log_entry.dart';

class LogFormDialog extends StatefulWidget {
  const LogFormDialog({
    super.key,
    required this.config,
    required this.defaultAmount,
    this.existing,
  });

  final LogConfig config;
  final int defaultAmount;
  final LogEntry? existing; // null = إضافة، غير كده = تعديل

  @override
  State<LogFormDialog> createState() => _LogFormDialogState();
}

class _LogFormDialogState extends State<LogFormDialog> {
  late final TextEditingController _amount;
  late final TextEditingController _note;
  late int _kind;
  late DateTime _date;
  bool _amountError = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _amount = TextEditingController(text: '${e?.amount ?? widget.defaultAmount}');
    _note = TextEditingController(text: e?.note ?? '');
    _kind = e?.kind ?? 0;
    _date = e?.date ?? DateUtils.dateOnly(DateTime.now());
  }

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (d != null) setState(() => _date = DateUtils.dateOnly(d));
  }

  void _save() {
    final n = int.tryParse(_amount.text.trim());
    if (n == null || n < 1) {
      setState(() => _amountError = true);
      return;
    }
    final e = widget.existing;
    Navigator.of(context).pop(LogEntry(
      id: e?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      date: _date,
      amount: n.clamp(1, 1000000),
      kind: _kind,
      note: _note.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.config;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: AppColors.charcoal,
        title: Text(widget.existing == null ? c.addLabel : c.editLabel),
        content: SizedBox(
          width: 440,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (c.kinds.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    children: [
                      for (var i = 0; i < c.kinds.length; i++)
                        ChoiceChip(
                          label: Text(c.kinds[i]),
                          selected: _kind == i,
                          selectedColor: AppColors.fire.withValues(alpha: 0.5),
                          onSelected: (_) => setState(() => _kind = i),
                        ),
                    ],
                  ),
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: TextField(
                    controller: _amount,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: c.amountLabel,
                      errorText: _amountError ? AppStrings.amountRequired : null,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: AppColors.fire),
                      ),
                    ),
                  ),
                ),
                if (c.quickAmounts.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Wrap(
                      spacing: 8,
                      children: [
                        for (final q in c.quickAmounts)
                          ActionChip(
                            label: Text('$q'),
                            onPressed: () => setState(() => _amount.text = '$q'),
                          ),
                      ],
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.event_rounded),
                    label: Text(
                        '${AppStrings.dateLabel}: ${_date.day}/${_date.month}/${_date.year}'),
                  ),
                ),
                AppTextField(
                  controller: _note,
                  label: AppStrings.noteOptional,
                  lines: 2,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: _save,
            style: FilledButton.styleFrom(backgroundColor: AppColors.fire),
            child: const Text(AppStrings.save),
          ),
        ],
      ),
    );
  }
}