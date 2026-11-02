import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class ProfileDateOfBirthForm extends StatelessWidget {
  const ProfileDateOfBirthForm({
    required this.dateOfBirth,
    required this.isLoading,
    required this.onSave,
    super.key,
  });

  final DateTime? dateOfBirth;
  final bool isLoading;
  final ValueChanged<DateTime?> onSave;

  Future<void> _chooseDate(BuildContext context) async {
    final now = DateTime.now();
    final firstDate = DateTime(1900);
    final suggestedDate =
        dateOfBirth ?? DateTime(now.year - 25, now.month, now.day);
    final initialDate = suggestedDate.isBefore(firstDate)
        ? firstDate
        : suggestedDate.isAfter(now)
        ? now
        : suggestedDate;
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: now,
    );
    if (selectedDate != null) {
      onSave(DateTime(selectedDate.year, selectedDate.month, selectedDate.day));
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(AppStrings.profileDateOfBirthLabel, style: textTheme.titleMedium),
        OutlinedButton.icon(
          onPressed: isLoading ? null : () => _chooseDate(context),
          icon: const Icon(Icons.calendar_today_outlined),
          label: Text(
            dateOfBirth == null
                ? AppStrings.profileChooseDateOfBirth
                : MaterialLocalizations.of(
                    context,
                  ).formatCompactDate(dateOfBirth!),
          ),
        ),
        if (dateOfBirth != null)
          TextButton(
            onPressed: isLoading ? null : () => onSave(null),
            child: const Text(AppStrings.profileClearDateOfBirth),
          ),
      ],
    );
  }
}
