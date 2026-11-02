import 'package:ai_operator_app/shared/constants/app_strings.dart';
import 'package:ai_operator_app/shared/theme/app_sizes.dart';
import 'package:ai_operator_app/shared/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class ProfileEmailForm extends StatefulWidget {
  const ProfileEmailForm({
    required this.savedEmail,
    required this.isLoading,
    required this.onSave,
    super.key,
  });

  final String savedEmail;
  final bool isLoading;
  final ValueChanged<String> onSave;

  @override
  State<ProfileEmailForm> createState() => _ProfileEmailFormState();
}

class _ProfileEmailFormState extends State<ProfileEmailForm> {
  final _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _emailController.text = widget.savedEmail;
  }

  @override
  void didUpdateWidget(ProfileEmailForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.savedEmail != oldWidget.savedEmail &&
        _emailController.text != widget.savedEmail) {
      _emailController.text = widget.savedEmail;
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        TextField(
          controller: _emailController,
          enabled: !widget.isLoading,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(
            labelText: AppStrings.profileEmailLabel,
            hintText: AppStrings.profileEmailHint,
          ),
          onSubmitted: (_) => widget.onSave(_emailController.text),
        ),
        FilledButton(
          onPressed: widget.isLoading
              ? null
              : () => widget.onSave(_emailController.text),
          child: widget.isLoading
              ? const SizedBox(
                  height: AppSizes.iconMd,
                  width: AppSizes.iconMd,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text(AppStrings.profileSaveEmail),
        ),
      ],
    );
  }
}
