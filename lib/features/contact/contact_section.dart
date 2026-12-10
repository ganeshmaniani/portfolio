import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/url_helper.dart';
import '../../core/widgets/hover_scale_card.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/section_wrapper.dart';
import '../../data/portfolio_data.dart';
import 'contact_form.dart';

/// Figma-aligned Contact section with centered 2-column form and quick contact pills.
class ContactSection extends StatelessWidget {
  const ContactSection({
    super.key,
    required this.sectionKey,
    required this.onVisibilityChanged,
  });

  final GlobalKey sectionKey;
  final ValueChanged<double> onVisibilityChanged;

  @override
  Widget build(BuildContext context) {
    final owner = PortfolioData.owner;

    return SectionWrapper(
      sectionId: 'contact',
      sectionKey: sectionKey,
      onVisibilityChanged: onVisibilityChanged,
      child: ScrollReveal(
        revealKey: const ValueKey('reveal-contact'),
        child: Column(
          children: [
            const SectionHeader(
              eyebrow: 'Contact me',
              title: 'Contact me',
              subtitle: 'Cultivating Connections: Reach Out and Connect with Me',
            ),
            const SizedBox(height: AppSpacing.xxl),
            const ContactForm(),
            const SizedBox(height: AppSpacing.xxl),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                _QuickContactChip(
                  icon: Icons.email_outlined,
                  label: owner.email,
                  onTap: () => UrlHelper.openEmail(
                    email: owner.email,
                    subject: 'Hello Sudalai Ganesh',
                    context: context,
                  ),
                ),
                _QuickContactChip(
                  icon: Icons.phone_outlined,
                  label: owner.phone,
                  onTap: () =>
                      UrlHelper.callPhone(owner.phone, context: context),
                ),
                _QuickContactChip(
                  faIcon: FontAwesomeIcons.linkedinIn,
                  label: 'LinkedIn',
                  onTap: () =>
                      UrlHelper.openUrl(owner.linkedInUrl, context: context),
                ),
                _QuickContactChip(
                  faIcon: FontAwesomeIcons.github,
                  label: 'GitHub',
                  onTap: () =>
                      UrlHelper.openUrl(owner.githubUrl, context: context),
                ),
                _QuickContactChip(
                  icon: Icons.location_on_outlined,
                  label: owner.location,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickContactChip extends StatelessWidget {
  const _QuickContactChip({
    this.icon,
    this.faIcon,
    required this.label,
    this.onTap,
  });

  final IconData? icon;
  final FaIconData? faIcon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return HoverScaleCard(
      onTap: onTap,
      borderRadius: AppRadii.sm,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm + 4,
      ),
      semanticLabel: label,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (faIcon != null)
            FaIcon(faIcon, size: 16, color: AppColors.primary)
          else
            Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: context.tokens.softText,
                    fontWeight: FontWeight.w600,
                  ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
