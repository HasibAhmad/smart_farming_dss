import 'package:flutter/material.dart';
import 'package:shamsi_date/shamsi_date.dart' as sh;

import 'package:smart_farming_dss/core/date/date_formatting.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';

/// Show a modal Solar Hijri date picker. Returns the chosen Gregorian
/// [DateTime] (midnight local) so callers can persist it directly to drift,
/// or `null` if dismissed.
///
/// The picker exposes year/month/day dropdowns; day count adjusts based on
/// the current Solar Hijri year+month via `Jalali.monthLength`. The current
/// selection is previewed bilingually (SH primary, Gregorian in parens).
Future<DateTime?> showSolarHijriDatePicker(
  BuildContext context, {
  DateTime? initial,
  int yearsBack = 5,
  int yearsForward = 5,
}) {
  final initialSh = SolarHijriAdapter.fromGregorian(initial ?? DateTime.now());
  return showDialog<DateTime>(
    context: context,
    builder: (_) => _SolarHijriPickerDialog(
      initial: initialSh,
      yearsBack: yearsBack,
      yearsForward: yearsForward,
    ),
  );
}

class _SolarHijriPickerDialog extends StatefulWidget {
  const _SolarHijriPickerDialog({
    required this.initial,
    required this.yearsBack,
    required this.yearsForward,
  });
  final SolarHijriDate initial;
  final int yearsBack;
  final int yearsForward;

  @override
  State<_SolarHijriPickerDialog> createState() =>
      _SolarHijriPickerDialogState();
}

class _SolarHijriPickerDialogState extends State<_SolarHijriPickerDialog> {
  late int _year = widget.initial.year;
  late int _month = widget.initial.month;
  late int _day = widget.initial.day;

  int _monthLength(int year, int month) => sh.Jalali(year, month).monthLength;

  void _clampDay() {
    final max = _monthLength(_year, _month);
    if (_day > max) _day = max;
  }

  @override
  Widget build(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    final years = List<int>.generate(
      widget.yearsBack + widget.yearsForward + 1,
      (i) => widget.initial.year - widget.yearsBack + i,
    );
    final months = List<int>.generate(12, (i) => i + 1);
    final days = List<int>.generate(_monthLength(_year, _month), (i) => i + 1);

    final preview = SolarHijriFormatter.formatBilingual(
      SolarHijriDate(year: _year, month: _month, day: _day),
      code,
    );

    return AlertDialog(
      key: const Key('shPicker.dialog'),
      title: Text(MaterialLocalizations.of(context).datePickerHelpText),
      content: SizedBox(
        width: 320,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _Spinner<int>(
                    key: const Key('shPicker.year'),
                    value: _year,
                    items: years,
                    label: (y) => SolarHijriFormatter.formatShort(
                      SolarHijriDate(year: y, month: 1, day: 1),
                      code,
                    ).split(' ').last,
                    onChanged: (v) => setState(() {
                      _year = v;
                      _clampDay();
                    }),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _Spinner<int>(
                    key: const Key('shPicker.month'),
                    value: _month,
                    items: months,
                    label: (m) => _monthName(m, code),
                    onChanged: (v) => setState(() {
                      _month = v;
                      _clampDay();
                    }),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _Spinner<int>(
                    key: const Key('shPicker.day'),
                    value: _day,
                    items: days,
                    label: (d) => SolarHijriFormatter.formatShort(
                      SolarHijriDate(year: _year, month: _month, day: d),
                      code,
                    ).split(' ').first,
                    onChanged: (v) => setState(() => _day = v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              preview,
              key: const Key('shPicker.preview'),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          key: const Key('shPicker.cancel'),
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          key: const Key('shPicker.ok'),
          onPressed: () {
            final greg = SolarHijriAdapter.toGregorian(
              SolarHijriDate(year: _year, month: _month, day: _day),
            );
            Navigator.of(context).pop(greg);
          },
          child: Text(MaterialLocalizations.of(context).okButtonLabel),
        ),
      ],
    );
  }

  String _monthName(int m, String code) {
    switch (code) {
      case 'ps':
        return solarHijriMonthsPashto[m];
      case 'en':
        return solarHijriMonthsEnglish[m];
      default:
        return solarHijriMonthsDari[m];
    }
  }
}

class _Spinner<T> extends StatelessWidget {
  const _Spinner({
    required this.value,
    required this.items,
    required this.label,
    required this.onChanged,
    super.key,
  });
  final T value;
  final List<T> items;
  final String Function(T) label;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        isDense: true,
      ),
      initialValue: value,
      isExpanded: true,
      items: items
          .map(
            (v) => DropdownMenuItem<T>(
              value: v,
              child: Text(
                label(v),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
          .toList(),
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    );
  }
}
