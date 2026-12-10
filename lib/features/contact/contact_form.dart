import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/custom_button.dart';
import 'contact_service.dart';

/// Figma-aligned 2-column centered contact form (Name, Email, Phone Number,
/// Service of Interest, Timeline, Project Details..., and Send button).
class ContactForm extends StatefulWidget {
  const ContactForm({
    super.key,
    this.service = const FormSubmitContactService(),
  });

  final ContactService service;

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _timelineController = TextEditingController();
  final _messageController = TextEditingController();

  String? _selectedService;
  bool _submitting = false;
  ContactSendResult? _result;

  static const List<String> _serviceOptions = [
    'Cross-Platform Mobile App (Flutter)',
    'Windows Desktop App (Flutter)',
    'API & Payment Integration',
    'Clean Architecture / Refactoring',
    'Full-Time Flutter Developer Role',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _timelineController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  ContactSubmission _buildSubmission() => ContactSubmission(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        service: _selectedService ?? '',
        timeline: _timelineController.text.trim(),
        message: _messageController.text.trim(),
      );

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final submission = _buildSubmission();
    setState(() {
      _submitting = true;
      _result = null;
    });

    final result = await widget.service.send(submission, context: context);

    if (!mounted) return;
    setState(() {
      _submitting = false;
      _result = result;
    });

    if (result.success) {
      _formKey.currentState?.reset();
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      _timelineController.clear();
      _messageController.clear();
      setState(() => _selectedService = null);

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(result.feedback)),
        );
    }
  }

  Future<void> _openMailtoFallback() async {
    await const MailtoContactService().send(
      _buildSubmission(),
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final textTheme = Theme.of(context).textTheme;
    final result = _result;

    final nameField = TextFormField(
      controller: _nameController,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.name],
      validator: Validators.requiredName,
      decoration: const InputDecoration(
        hintText: 'Name',
        prefixIcon: Icon(Icons.person_outline_rounded, size: 20),
      ),
    );

    final emailField = TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.email],
      validator: Validators.email,
      decoration: const InputDecoration(
        hintText: 'Email',
        prefixIcon: Icon(Icons.email_outlined, size: 20),
      ),
    );

    final phoneField = TextFormField(
      controller: _phoneController,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.telephoneNumber],
      decoration: const InputDecoration(
        hintText: 'Phone Number',
        prefixIcon: Icon(Icons.phone_outlined, size: 20),
      ),
    );

    final serviceDropdown = DropdownButtonFormField<String>(
      initialValue: _selectedService,
      isExpanded: true,
      dropdownColor: Theme.of(context).colorScheme.surface,
      icon: const Icon(Icons.keyboard_arrow_down_rounded),
      decoration: const InputDecoration(
        hintText: 'Service of Interest',
      ),
      items: [
        for (final option in _serviceOptions)
          DropdownMenuItem(
            value: option,
            child: Text(
              option,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: (value) => setState(() => _selectedService = value),
    );

    final timelineField = TextFormField(
      controller: _timelineController,
      textInputAction: TextInputAction.next,
      decoration: const InputDecoration(
        hintText: 'Timeline',
        prefixIcon: Icon(Icons.schedule_rounded, size: 20),
      ),
    );

    final detailsField = TextFormField(
      controller: _messageController,
      minLines: 5,
      maxLines: 7,
      textInputAction: TextInputAction.newline,
      validator: Validators.message,
      decoration: const InputDecoration(
        hintText: 'Project Details...',
        alignLabelWithHint: true,
      ),
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1012),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isMobile) ...[
              nameField,
              const SizedBox(height: AppSpacing.md),
              emailField,
              const SizedBox(height: AppSpacing.md),
              phoneField,
              const SizedBox(height: AppSpacing.md),
              serviceDropdown,
              const SizedBox(height: AppSpacing.md),
              timelineField,
              const SizedBox(height: AppSpacing.md),
              detailsField,
            ] else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: nameField),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: emailField),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: phoneField),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: serviceDropdown),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: timelineField),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: detailsField),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            if (result != null)
              Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.md),
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: (result.success ? AppColors.success : AppColors.error)
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                  border: Border.all(
                    color: (result.success ? AppColors.success : AppColors.error)
                        .withValues(alpha: 0.4),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          result.success
                              ? Icons.check_circle_rounded
                              : Icons.info_outline_rounded,
                          color: result.success
                              ? AppColors.success
                              : AppColors.error,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            result.feedback,
                            style: textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                    if (!result.success) ...[
                      const SizedBox(height: AppSpacing.sm),
                      TextButton.icon(
                        onPressed: _openMailtoFallback,
                        icon: const Icon(Icons.open_in_new_rounded, size: 16),
                        label: const Text('Open in Mail App Instead'),
                      ),
                    ],
                  ],
                ),
              ),
            Align(
              alignment: isMobile ? Alignment.center : Alignment.centerRight,
              child: CustomButton(
                label: 'Send',
                variant: CustomButtonVariant.outlined,
                isLoading: _submitting,
                onPressed: _submit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
