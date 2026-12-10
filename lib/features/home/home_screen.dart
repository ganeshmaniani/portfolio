import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../about/about_section.dart';
import '../contact/contact_section.dart';
import '../education/education_section.dart';
import '../experience/experience_section.dart';
import '../footer/footer_section.dart';
import '../hero/hero_section.dart';
import '../projects/projects_section.dart';
import '../skills/skills_section.dart';
import 'mobile_drawer.dart';
import 'navbar.dart';
import 'navigation_provider.dart';

/// Main single-page responsive portfolio host coordinating smooth scrolling,
/// throttled active section tracking, sticky navigation, and back-to-top actions.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scrollController = ScrollController();

  final Map<PortfolioSection, GlobalKey> _sectionKeys = {
    for (final section in PortfolioSection.values) section: GlobalKey(),
  };

  bool _isNavElevated = false;
  bool _programmaticScrolling = false;
  double _lastCheckedOffset = -100;

  @override
  void initState() {
    super.initState();
    if (VisibilityDetectorController.instance.updateInterval != Duration.zero) {
      VisibilityDetectorController.instance.updateInterval =
          const Duration(milliseconds: 80);
    }
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients || !mounted) return;
    final offset = _scrollController.offset;

    final shouldElevate = offset > 12;
    if (shouldElevate != _isNavElevated) {
      setState(() => _isNavElevated = shouldElevate);
    }

    ref.read(showBackToTopProvider.notifier).setVisible(offset > 420);

    final maxExtent = _scrollController.position.maxScrollExtent;
    if (maxExtent > 0) {
      ref.read(scrollProgressProvider.notifier).setProgress(offset / maxExtent);
    }

    if (!_programmaticScrolling && (offset - _lastCheckedOffset).abs() >= 48) {
      _lastCheckedOffset = offset;
      _updateActiveSectionFromScroll();
    }
  }

  void _updateActiveSectionFromScroll() {
    const anchorY = 140.0;
    PortfolioSection current = PortfolioSection.home;

    for (final section in PortfolioSection.values) {
      final box =
          _sectionKeys[section]?.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      final top = box.localToGlobal(Offset.zero).dy;
      if (top <= anchorY) {
        current = section;
      }
    }

    ref.read(activeSectionProvider.notifier).setSection(current);
  }

  Future<void> _scrollToSection(PortfolioSection section) async {
    ref.read(activeSectionProvider.notifier).setSection(section);

    if (section == PortfolioSection.home && _scrollController.hasClients) {
      _programmaticScrolling = true;
      await _scrollController.animateTo(
        0,
        duration: AppDurations.scroll,
        curve: AppDurations.defaultCurve,
      );
      _programmaticScrolling = false;
      return;
    }

    final keyContext = _sectionKeys[section]?.currentContext;
    if (keyContext == null) return;

    _programmaticScrolling = true;
    await Scrollable.ensureVisible(
      keyContext,
      duration: AppDurations.scroll,
      curve: AppDurations.defaultCurve,
      alignment: 0.02,
    );
    _programmaticScrolling = false;
  }

  @override
  Widget build(BuildContext context) {
    final showBackToTop = ref.watch(showBackToTopProvider);
    final navHeight = context.isDesktop
        ? AppConstants.navbarHeightDesktop
        : AppConstants.navbarHeightMobile;

    return Scaffold(
      key: _scaffoldKey,
      endDrawer: MobileNavDrawer(onSelectSection: _scrollToSection),
      floatingActionButton: BackToTopFloatingButton(
        visible: showBackToTop,
        onPressed: () => _scrollToSection(PortfolioSection.home),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.only(top: navHeight),
              child: Column(
                children: [
                  HeroSection(
                    sectionKey: _sectionKeys[PortfolioSection.home]!,
                    onVisibilityChanged: (_) {},
                    onViewProjects: () =>
                        _scrollToSection(PortfolioSection.projects),
                    onContactMe: () =>
                        _scrollToSection(PortfolioSection.contact),
                  ),
                  SkillsSection(
                    sectionKey: _sectionKeys[PortfolioSection.skills]!,
                    onVisibilityChanged: (_) {},
                  ),
                  AboutSection(
                    sectionKey: _sectionKeys[PortfolioSection.about]!,
                    onVisibilityChanged: (_) {},
                  ),
                  ExperienceSection(
                    sectionKey: _sectionKeys[PortfolioSection.experience]!,
                    onVisibilityChanged: (_) {},
                  ),
                  ProjectsSection(
                    sectionKey: _sectionKeys[PortfolioSection.projects]!,
                    onVisibilityChanged: (_) {},
                  ),
                  EducationSection(
                    sectionKey: _sectionKeys[PortfolioSection.education]!,
                    onVisibilityChanged: (_) {},
                  ),
                  ContactSection(
                    sectionKey: _sectionKeys[PortfolioSection.contact]!,
                    onVisibilityChanged: (_) {},
                  ),
                  FooterSection(
                    onBackToTop: () => _scrollToSection(PortfolioSection.home),
                    onSelectSection: _scrollToSection,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: PortfolioNavbar(
              isElevated: _isNavElevated,
              onSelectSection: _scrollToSection,
              onOpenDrawer: () => _scaffoldKey.currentState?.openEndDrawer(),
            ),
          ),
        ],
      ),
    );
  }
}
