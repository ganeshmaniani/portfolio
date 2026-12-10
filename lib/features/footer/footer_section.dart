import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/url_helper.dart';
import '../../core/widgets/social_icon_button.dart';
import '../../data/portfolio_data.dart';
import '../home/navigation_provider.dart';

/// Figma-aligned centered footer featuring gradient brand mark, nav links,
/// circular social icons, direct email & phone, and copyright divider.
class FooterSection extends StatelessWidget {
  const FooterSection({
    super.key,
    required this.onBackToTop,
    this.onSelectSection,
  });

  final VoidCallback onBackToTop;
  final ValueChanged<PortfolioSection>? onSelectSection;

  @override
  Widget build(BuildContext context) {
    final owner = PortfolioData.owner;
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      color: tokens.cardBackground,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSpacing.md : AppSpacing.xl,
        vertical: AppSpacing.xxl - 8,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppConstants.maxContentWidth,
          ),
          child: Column(
            children: [
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.logoGradient.createShader(bounds),
                child: Text(
                  'GANESH',
                  style: GoogleFonts.k2d(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: isMobile ? AppSpacing.md : AppSpacing.xxl - 8,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final section in const [
                    PortfolioSection.home,
                    PortfolioSection.skills,
                    PortfolioSection.about,
                    PortfolioSection.projects,
                    PortfolioSection.contact,
                  ])
                    TextButton(
                      onPressed: () {
                        if (onSelectSection != null) {
                          onSelectSection!(section);
                        } else {
                          onBackToTop();
                        }
                      },
                      child: Text(
                        section.label,
                        style: textTheme.bodyLarge?.copyWith(
                          color: AppColors.darkTextSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.sm,
                children: [
                  SocialIconButton(
                    faIcon: FontAwesomeIcons.github,
                    tooltip: 'GitHub',
                    onPressed: () =>
                        UrlHelper.openUrl(owner.githubUrl, context: context),
                  ),
                  SocialIconButton(
                    faIcon: FontAwesomeIcons.linkedinIn,
                    tooltip: 'LinkedIn',
                    onPressed: () =>
                        UrlHelper.openUrl(owner.linkedInUrl, context: context),
                  ),
                  SocialIconButton(
                    icon: Icons.email_outlined,
                    tooltip: 'Email',
                    onPressed: () => UrlHelper.openEmail(
                      email: owner.email,
                      context: context,
                    ),
                  ),
                  SocialIconButton(
                    icon: Icons.phone_outlined,
                    tooltip: 'Phone',
                    onPressed: () =>
                        UrlHelper.callPhone(owner.phone, context: context),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: AppSpacing.xl,
                runSpacing: AppSpacing.md,
                children: [
                  InkWell(
                    onTap: () => UrlHelper.openEmail(
                      email: owner.email,
                      context: context,
                    ),
                    borderRadius: BorderRadius.circular(AppRadii.sm),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.email_outlined,
                            size: 20,
                            color: AppColors.darkTextSecondary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: Text(
                              owner.email,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleSmall?.copyWith(
                                color: AppColors.darkTextSecondary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () =>
                        UrlHelper.callPhone(owner.phone, context: context),
                    borderRadius: BorderRadius.circular(AppRadii.sm),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.phone_outlined,
                            size: 20,
                            color: AppColors.darkTextSecondary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: Text(
                              owner.phone,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleSmall?.copyWith(
                                color: AppColors.darkTextSecondary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Divider(color: tokens.border, height: 1),
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.xs,
                children: [
                  Text(
                    '© ${DateTime.now().year} ${owner.name} • Built with Flutter',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(
                      color: tokens.mutedText,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: onBackToTop,
                    icon: const Icon(Icons.arrow_upward_rounded, size: 16),
                    label: const Text('Back to top'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Floating Back-to-Top button appearing when the user scrolls down the page.
class BackToTopFloatingButton extends StatelessWidget {
  const BackToTopFloatingButton({
    super.key,
    required this.visible,
    required this.onPressed,
  });

  final bool visible;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedScale(
        scale: visible ? 1.0 : 0.0,
        duration: AppDurations.fast,
        curve: AppDurations.defaultCurve,
        child: AnimatedOpacity(
          opacity: visible ? 1.0 : 0.0,
          duration: AppDurations.fast,
          child: Semantics(
            button: true,
            label: 'Back to top',
            child: Tooltip(
              message: 'Back to top',
              child: FloatingActionButton(
                onPressed: onPressed,
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                child: const Icon(Icons.keyboard_arrow_up_rounded, size: 28),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
