import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/utils/url_helper.dart';
import '../../data/portfolio_data.dart';

/// Payload submitted by the Figma-aligned contact form.
@immutable
class ContactSubmission {
  const ContactSubmission({
    required this.name,
    required this.email,
    required this.message,
    this.phone = '',
    this.service = '',
    this.timeline = '',
  });

  final String name;
  final String email;
  final String message;
  final String phone;
  final String service;
  final String timeline;
}

/// Result returned by a [ContactService] delivery attempt.
@immutable
class ContactSendResult {
  const ContactSendResult({
    required this.success,
    required this.feedback,
  });

  final bool success;
  final String feedback;
}

/// Pluggable contract for delivering contact messages directly or via email client.
abstract interface class ContactService {
  Future<ContactSendResult> send(
    ContactSubmission submission, {
    BuildContext? context,
  });
}

/// Sends messages directly to [recipientEmail] over HTTPS via FormSubmit.co
/// without opening Outlook or a local mail client.
class FormSubmitContactService implements ContactService {
  const FormSubmitContactService({
    this.recipientEmail = 'sudalaiganesh05@gmail.com',
    this.client,
  });

  final String recipientEmail;
  final http.Client? client;

  @override
  Future<ContactSendResult> send(
    ContactSubmission submission, {
    BuildContext? context,
  }) async {
    final httpClient = client ?? http.Client();
    final shouldCloseClient = client == null;

    try {
      final response = await httpClient
          .post(
            Uri.parse('https://formsubmit.co/ajax/$recipientEmail'),
            headers: const {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({
              'name': submission.name,
              'email': submission.email,
              if (submission.phone.isNotEmpty) 'phone': submission.phone,
              if (submission.service.isNotEmpty) 'service': submission.service,
              if (submission.timeline.isNotEmpty)
                'timeline': submission.timeline,
              'message': submission.message,
              '_subject': 'Portfolio Contact from ${submission.name}',
              '_replyto': submission.email,
              '_captcha': 'false',
              '_template': 'table',
            }),
          )
          .timeout(const Duration(seconds: 90));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        dynamic decoded;
        try {
          decoded = jsonDecode(response.body);
        } catch (_) {
          decoded = null;
        }

        final successVal = decoded is Map ? decoded['success'] : null;
        final ok = successVal == true ||
            successVal?.toString().toLowerCase() == 'true';
        final serverMsg =
            decoded is Map ? decoded['message']?.toString() : null;

        if (ok) {
          return const ContactSendResult(
            success: true,
            feedback:
                'Message sent directly to Sudalai Ganesh! I will get back to you soon.',
          );
        }

        return ContactSendResult(
          success: false,
          feedback: serverMsg ??
              'Activation required: check $recipientEmail for the FormSubmit confirmation link.',
        );
      }

      return ContactSendResult(
        success: false,
        feedback:
            'Could not send right now (HTTP ${response.statusCode}). You can also email $recipientEmail directly.',
      );
    } on TimeoutException {
      return ContactSendResult(
        success: false,
        feedback:
            'The mail relay took longer than expected to respond. Please check or email $recipientEmail directly.',
      );
    } catch (_) {
      return ContactSendResult(
        success: false,
        feedback:
            'Network error while sending. Please check your connection or email $recipientEmail directly.',
      );
    } finally {
      if (shouldCloseClient) {
        httpClient.close();
      }
    }
  }
}

/// Sends messages directly via Web3Forms (free API key from https://web3forms.com).
class Web3FormsContactService implements ContactService {
  Web3FormsContactService({
    required this.accessKey,
    http.Client? client,
  }) : _client = client ?? http.Client();

  final String accessKey;
  final http.Client _client;

  @override
  Future<ContactSendResult> send(
    ContactSubmission submission, {
    BuildContext? context,
  }) async {
    try {
      final response = await _client.post(
        Uri.parse('https://api.web3forms.com/submit'),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'access_key': accessKey,
          'name': submission.name,
          'email': submission.email,
          if (submission.phone.isNotEmpty) 'phone': submission.phone,
          if (submission.service.isNotEmpty) 'service': submission.service,
          if (submission.timeline.isNotEmpty) 'timeline': submission.timeline,
          'subject': 'Portfolio Contact from ${submission.name}',
          'message': submission.message,
        }),
      );
      final ok = response.statusCode >= 200 && response.statusCode < 300;
      return ContactSendResult(
        success: ok,
        feedback: ok
            ? 'Message sent directly to Sudalai Ganesh!'
            : 'Unable to send via Web3Forms (${response.statusCode}).',
      );
    } catch (_) {
      return const ContactSendResult(
        success: false,
        feedback: 'Network error while sending via Web3Forms.',
      );
    }
  }
}

/// Sends messages directly via Formspree (https://formspree.io/f/YOUR_ID).
class FormspreeContactService implements ContactService {
  FormspreeContactService({
    required this.endpoint,
    http.Client? client,
  }) : _client = client ?? http.Client();

  final String endpoint;
  final http.Client _client;

  @override
  Future<ContactSendResult> send(
    ContactSubmission submission, {
    BuildContext? context,
  }) async {
    try {
      final response = await _client.post(
        Uri.parse(endpoint),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'name': submission.name,
          'email': submission.email,
          if (submission.phone.isNotEmpty) 'phone': submission.phone,
          if (submission.service.isNotEmpty) 'service': submission.service,
          if (submission.timeline.isNotEmpty) 'timeline': submission.timeline,
          'message': submission.message,
        }),
      );
      final ok = response.statusCode >= 200 && response.statusCode < 300;
      return ContactSendResult(
        success: ok,
        feedback: ok
            ? 'Message sent directly to Sudalai Ganesh!'
            : 'Unable to send via Formspree (${response.statusCode}).',
      );
    } catch (_) {
      return const ContactSendResult(
        success: false,
        feedback: 'Network error while sending via Formspree.',
      );
    }
  }
}

/// Sends messages directly via EmailJS REST API (https://www.emailjs.com).
class EmailJsContactService implements ContactService {
  EmailJsContactService({
    required this.serviceId,
    required this.templateId,
    required this.publicKey,
    http.Client? client,
  }) : _client = client ?? http.Client();

  final String serviceId;
  final String templateId;
  final String publicKey;
  final http.Client _client;

  @override
  Future<ContactSendResult> send(
    ContactSubmission submission, {
    BuildContext? context,
  }) async {
    try {
      final response = await _client.post(
        Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'service_id': serviceId,
          'template_id': templateId,
          'user_id': publicKey,
          'template_params': {
            'from_name': submission.name,
            'from_email': submission.email,
            'phone': submission.phone,
            'service': submission.service,
            'timeline': submission.timeline,
            'message': submission.message,
          },
        }),
      );
      final ok = response.statusCode >= 200 && response.statusCode < 300;
      return ContactSendResult(
        success: ok,
        feedback: ok
            ? 'Message sent directly to Sudalai Ganesh!'
            : 'Unable to send via EmailJS (${response.statusCode}).',
      );
    } catch (_) {
      return const ContactSendResult(
        success: false,
        feedback: 'Network error while sending via EmailJS.',
      );
    }
  }
}

/// Fallback implementation opening the visitor's local email app via `mailto:`.
class MailtoContactService implements ContactService {
  const MailtoContactService();

  @override
  Future<ContactSendResult> send(
    ContactSubmission submission, {
    BuildContext? context,
  }) async {
    final details = [
      'Name: ${submission.name}',
      'Email: ${submission.email}',
      if (submission.phone.isNotEmpty) 'Phone: ${submission.phone}',
      if (submission.service.isNotEmpty) 'Service: ${submission.service}',
      if (submission.timeline.isNotEmpty) 'Timeline: ${submission.timeline}',
      '',
      submission.message,
    ].join('\n');

    final opened = await UrlHelper.openEmail(
      email: PortfolioData.owner.email,
      subject: 'Portfolio Contact from ${submission.name}',
      body: details,
      context: context,
    );

    return ContactSendResult(
      success: opened,
      feedback: opened
          ? 'Email draft opened in your mail app.'
          : 'Could not open your mail app.',
    );
  }
}
