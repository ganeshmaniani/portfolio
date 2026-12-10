import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import 'models/education_model.dart';
import 'models/experience_model.dart';
import 'models/owner_profile.dart';
import 'models/project_model.dart';
import 'models/skill_model.dart';

/// Single source of truth for all portfolio content.
///
/// Edit values here to update text, skills, experience, projects, education,
/// or social links without modifying any UI widgets.
abstract final class PortfolioData {
  static const OwnerProfile owner = OwnerProfile(
    name: 'Sudalai Ganesh M',
    initials: 'SG',
    title: 'Flutter Developer',
    typingRoles: [
      'Flutter Developer',
      'Cross-Platform App Builder',
      'Clean Architecture Enthusiast',
    ],
    tagline:
        'Building fast, scalable Android, iOS & Desktop apps with Flutter, Dart, and Clean Architecture.',
    location: 'Thoothukudi, Tamil Nadu, India',
    email: 'sudalaiganesh05@gmail.com',
    phone: '0638 231 6011',
    linkedInUrl: 'https://linkedin.com/in/sudalai-ganesh-m/',
    githubUrl: 'https://github.com/ganeshmaniani',
    summary:
        'Flutter Developer with 3+ years of experience building cross-platform mobile applications for Android and iOS using Flutter and Dart. Proficient in REST API integration, state management (Provider, Riverpod), Clean Architecture, and local databases (SQFlite). Delivers scalable, high-performance apps across fintech, logistics, healthcare, and e-commerce.',
    stats: [
      ProfileStat(
        value: '3+',
        label: 'Years Experience',
        subtitle: 'Production Flutter & Dart',
        icon: Icons.workspace_premium_rounded,
      ),
      ProfileStat(
        value: '17+',
        label: 'Projects Delivered',
        subtitle: 'Mobile & Windows Desktop',
        icon: Icons.rocket_launch_rounded,
      ),
      ProfileStat(
        value: '4',
        label: 'Core Domains',
        subtitle: 'Fintech, Logistics, Healthcare & E-commerce',
        icon: Icons.layers_rounded,
      ),
    ],
    domains: ['Fintech', 'Logistics', 'Healthcare', 'E-commerce'],
  );

  static const List<SkillCategory> skillCategories = [
    SkillCategory(
      title: 'Languages & Framework',
      subtitle: 'Core cross-platform SDK & language mastery',
      icon: Icons.flutter_dash_rounded,
      accentColor: AppColors.primary,
      skills: [
        SkillItem(name: 'Flutter', proficiency: 0.95, icon: Icons.widgets_rounded),
        SkillItem(name: 'Dart', proficiency: 0.94, icon: Icons.code_rounded),
      ],
    ),
    SkillCategory(
      title: 'State Management',
      subtitle: 'Predictable, testable reactive app state',
      icon: Icons.hub_rounded,
      accentColor: AppColors.secondary,
      skills: [
        SkillItem(name: 'Riverpod', proficiency: 0.92, icon: Icons.bolt_rounded),
        SkillItem(name: 'Provider', proficiency: 0.93, icon: Icons.account_tree_rounded),
      ],
    ),
    SkillCategory(
      title: 'APIs & Integration',
      subtitle: 'Real-time services, maps, and payments',
      icon: Icons.api_rounded,
      accentColor: AppColors.indigo,
      skills: [
        SkillItem(name: 'REST', proficiency: 0.94, icon: Icons.http_rounded),
        SkillItem(name: 'GraphQL', proficiency: 0.85, icon: Icons.schema_rounded),
        SkillItem(name: 'Firebase', proficiency: 0.88, icon: Icons.local_fire_department_rounded),
        SkillItem(name: 'Google Maps API', proficiency: 0.90, icon: Icons.map_rounded),
        SkillItem(name: 'Razorpay', proficiency: 0.89, icon: Icons.payment_rounded),
      ],
    ),
    SkillCategory(
      title: 'Database',
      subtitle: 'Offline-first persistence & relational backends',
      icon: Icons.storage_rounded,
      accentColor: Color(0xFFF59E0B),
      skills: [
        SkillItem(name: 'SQFlite', proficiency: 0.91, icon: Icons.sd_storage_rounded),
        SkillItem(name: 'MySQL', proficiency: 0.84, icon: Icons.table_chart_rounded),
      ],
    ),
    SkillCategory(
      title: 'Architecture & Tools',
      subtitle: 'Maintainable engineering workflows',
      icon: Icons.architecture_rounded,
      accentColor: Color(0xFFEC4899),
      skills: [
        SkillItem(name: 'Clean Architecture', proficiency: 0.90, icon: Icons.layers_rounded),
        SkillItem(name: 'Git', proficiency: 0.90, icon: Icons.merge_type_rounded),
        SkillItem(name: 'GitHub', proficiency: 0.89, icon: Icons.terminal_rounded),
        SkillItem(name: 'VS Code', proficiency: 0.94, icon: Icons.edit_note_rounded),
        SkillItem(name: 'Android Studio', proficiency: 0.88, icon: Icons.android_rounded),
      ],
    ),
    SkillCategory(
      title: 'Specialized Capabilities',
      subtitle: 'Device hardware, sync, and background execution',
      icon: Icons.sensors_rounded,
      accentColor: Color(0xFF06B6D4),
      skills: [
        SkillItem(name: 'Push Notifications', proficiency: 0.90, icon: Icons.notifications_active_rounded),
        SkillItem(name: 'Barcode Scanning', proficiency: 0.88, icon: Icons.qr_code_scanner_rounded),
        SkillItem(name: 'Background Services', proficiency: 0.86, icon: Icons.sync_rounded),
        SkillItem(name: 'Offline Sync', proficiency: 0.89, icon: Icons.cloud_off_rounded),
        SkillItem(name: 'Real-time Tracking', proficiency: 0.91, icon: Icons.gps_fixed_rounded),
      ],
    ),
  ];

  static const List<Experience> experiences = [
    Experience(
      company: 'Wenoxo Technology',
      location: 'Nagercoil',
      role: 'Flutter Developer',
      period: 'Sep 2024 – Present',
      isCurrent: true,
      highlights: [
        'Develop cross-platform apps for Android and iOS using Flutter and Dart.',
        'Translate business requirements into scalable UI/UX with product owners and designers.',
        'Integrate REST and GraphQL APIs with Provider and Riverpod.',
        'Optimize performance, responsiveness, and cross-device compatibility.',
        'Participate in sprint planning, estimation, and code reviews in Agile.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'Riverpod',
        'Provider',
        'REST & GraphQL',
        'Clean Architecture',
      ],
    ),
    Experience(
      company: 'Vingreen Technology',
      location: 'Chennai',
      role: 'Flutter Developer',
      period: 'Jun 2023 – Aug 2024',
      isCurrent: false,
      highlights: [
        'Designed clean, intuitive UIs using Flutter\'s widget library.',
        'Integrated backend services for real-time data sync across modules.',
        'Built and tested Flutter/Dart code using Riverpod patterns.',
        'Managed source code and collaborative branching workflows with Git.',
      ],
      techStack: [
        'Flutter',
        'Dart',
        'Riverpod',
        'SQFlite',
        'Google Maps API',
        'Git',
      ],
    ),
  ];

  static const List<Project> projects = [
    // Wenoxo Technology (12 projects)
    Project(
      id: 'figgy',
      title: 'Figgy',
      company: 'Wenoxo Technology',
      shortDescription:
          'Food ordering platform with 3 connected apps for User, Shop, and Delivery Agent.',
      fullDescription:
          'A complete three-app food ordering ecosystem connecting customers, restaurant partners, and delivery agents with synchronized order lifecycle updates and real-time status flows.',
      techStack: ['Flutter', 'Dart', 'REST API', 'Provider', 'Push Notifications'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.ecommerce, ProjectFilter.logistics],
      domainBadge: 'E-commerce',
      icon: Icons.fastfood_rounded,
      accentColor: Color(0xFFF97316),
      imageAsset: 'assets/projects/figgy.jpg',
      highlights: [
        'Synchronized 3-role workflow across Customer, Shop, and Delivery Agent apps',
        'Live order acceptance, preparation status, and dispatch handoff',
        'Responsive catalog browsing, cart state, and order notifications',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'chaarulaya',
      title: 'Chaarulaya',
      company: 'Wenoxo Technology',
      shortDescription:
          'Music academy management app to coordinate students, classes, and courses.',
      fullDescription:
          'Dedicated mobile platform for a music academy enabling staff and learners to manage student enrollments, class timetables, and structured course progress cleanly.',
      techStack: ['Flutter', 'Dart', 'REST API', 'Provider'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.utility],
      domainBadge: 'Utility / EdTech',
      icon: Icons.music_note_rounded,
      accentColor: Color(0xFF8B5CF6),
      imageAsset: 'assets/projects/chaarulaya.jpg',
      highlights: [
        'Student onboarding, batch grouping, and attendance overview',
        'Structured course syllabus and class schedule management',
        'Clean, accessible UI built for daily academy operations',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'green-tech',
      title: 'Green Tech',
      company: 'Wenoxo Technology',
      shortDescription:
          'Manufacturing & distribution app connecting manufacturers, distributors, and dealers.',
      fullDescription:
          'B2B manufacturing and supply distribution mobile suite powered by REST APIs and Provider state management to streamline orders across manufacturers, distributors, and retail dealers.',
      techStack: ['Flutter', 'Dart', 'REST API', 'Provider', 'Clean Architecture'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.ecommerce, ProjectFilter.logistics],
      domainBadge: 'Logistics & B2B',
      icon: Icons.factory_rounded,
      accentColor: Color(0xFF10B981),
      imageAsset: 'assets/projects/green_tech.jpg',
      highlights: [
        'Role-aware workflows for Manufacturers, Distributors, and Dealers',
        'Reliable REST API integration using Provider state management',
        'Inventory visibility, bulk order tracking, and dealer reporting',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'kings-chic',
      title: 'Kings Chic',
      company: 'Wenoxo Technology',
      shortDescription:
          'Multi-role food delivery app with Google Maps tracking and Razorpay payments.',
      fullDescription:
          'Feature-rich multi-role food delivery platform integrating Google Maps API for live delivery route tracking and Razorpay for seamless digital checkout.',
      techStack: ['Flutter', 'Google Maps API', 'Razorpay', 'REST API', 'Riverpod'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.ecommerce, ProjectFilter.logistics],
      domainBadge: 'Food Delivery',
      icon: Icons.delivery_dining_rounded,
      accentColor: Color(0xFFEF4444),
      imageAsset: 'assets/projects/kings_chic.jpg',
      highlights: [
        'Real-time driver tracking and pin drop via Google Maps API',
        'Secure online payment checkout powered by Razorpay',
        'Multi-role dashboards for orders, kitchen status, and delivery',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'billing-software',
      title: 'Billing Software',
      company: 'Wenoxo Technology',
      shortDescription:
          'Windows desktop billing application (Flutter Desktop + MySQL) with receipt printing.',
      fullDescription:
          'High-speed Windows desktop point-of-sale and invoicing application built with Flutter Desktop and MySQL, featuring itemized billing, tax calculations, and thermal receipt printing.',
      techStack: ['Flutter Desktop', 'Dart', 'MySQL', 'Receipt Printing'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.fintech, ProjectFilter.utility],
      domainBadge: 'Desktop POS',
      icon: Icons.receipt_long_rounded,
      accentColor: Color(0xFF0EA5E9),
      imageAsset: 'assets/projects/billing_software.jpg',
      highlights: [
        'Native Windows desktop performance with keyboard-friendly billing flow',
        'Direct MySQL persistence for invoices, items, and daily summaries',
        'Formatted thermal/desktop receipt printing support',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'elite-kpj',
      title: 'Elite KPJ',
      company: 'Wenoxo Technology',
      shortDescription:
          'Gold saving scheme app with Razorpay checkout, scheme tracking, and transaction history.',
      fullDescription:
          'Customer-facing fintech jewelry savings app enabling users to enroll in gold saving schemes, pay monthly installments via Razorpay, and monitor maturity progress and payment logs.',
      techStack: ['Flutter', 'Razorpay', 'REST API', 'Riverpod', 'Clean Architecture'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.fintech],
      domainBadge: 'Fintech',
      icon: Icons.savings_rounded,
      accentColor: Color(0xFFEAB308),
      imageAsset: 'assets/projects/elite_kpj.jpg',
      highlights: [
        'End-to-end Razorpay installment payment integration',
        'Interactive scheme progress tracker and installment schedule',
        'Detailed downloadable transaction and receipt history',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'elite-kpj-admin',
      title: 'Elite KPJ Admin',
      company: 'Wenoxo Technology',
      shortDescription:
          'Admin portal for schemes, registrations, deposit approvals, and financial monitoring.',
      fullDescription:
          'Companion administrative portal for Elite KPJ allowing finance and operations teams to configure saving schemes, verify customer registrations, approve deposits, and track collections.',
      techStack: ['Flutter', 'REST API', 'Provider', 'Financial Analytics'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.fintech, ProjectFilter.utility],
      domainBadge: 'Fintech Admin',
      icon: Icons.admin_panel_settings_rounded,
      accentColor: Color(0xFFD97706),
      imageAsset: 'assets/projects/elite_kpj.jpg',
      highlights: [
        'Scheme creation, customer KYC/registration review, and ledger controls',
        'Deposit approval workflow with audit-friendly status tracking',
        'Real-time financial monitoring summaries for daily reconciliations',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'attendance-management',
      title: 'Attendance Management App',
      company: 'Wenoxo Technology',
      shortDescription:
          'Offline-first employee attendance app with barcode check-in/out and auto server sync.',
      fullDescription:
          'Resilient offline-first attendance solution using local SQFlite storage and barcode scanning for instant employee check-in/out, automatically syncing queued records when connectivity resumes.',
      techStack: ['Flutter', 'SQFlite', 'Barcode Scanning', 'Offline Sync', 'REST API'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.utility],
      domainBadge: 'Utility',
      icon: Icons.qr_code_scanner_rounded,
      accentColor: Color(0xFF14B8A6),
      imageAsset: 'assets/projects/attendance_management.jpg',
      highlights: [
        'Fast barcode check-in and check-out with zero network dependency',
        'SQFlite local queue with automatic background server synchronization',
        'Shift logs and conflict-safe sync status indicators',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'al-partner',
      title: 'AL Partner',
      company: 'Wenoxo Technology',
      shortDescription:
          'Multi-role app (Admin, Delivery Agent, Operations Coordinator) for catalogs, orders & finance.',
      fullDescription:
          'Unified operations platform supporting Admins, Delivery Agents, and Operations Coordinators with role-based permissions for catalog management, order fulfillment, and financial tracking.',
      techStack: ['Flutter', 'GraphQL', 'REST API', 'Riverpod', 'Clean Architecture'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.ecommerce, ProjectFilter.logistics],
      domainBadge: 'Operations',
      icon: Icons.hub_rounded,
      accentColor: Color(0xFF6366F1),
      imageAsset: 'assets/projects/al_partner.jpg',
      highlights: [
        'Role-based views tailored for Admin, Coordinator, and Delivery Agent',
        'Product catalog management, dispatch routing, and order reconciliation',
        'Integrated settlement and finance overview modules',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'npe',
      title: 'NPE',
      company: 'Wenoxo Technology',
      shortDescription:
          'Closed-loop digital wallet application featuring instant QR code payments.',
      fullDescription:
          'Secure closed-loop digital wallet app designed for fast QR-based merchant payments, wallet top-ups, balance tracking, and instant transaction confirmations.',
      techStack: ['Flutter', 'QR Payments', 'REST API', 'Riverpod', 'Fintech'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.fintech],
      domainBadge: 'Fintech',
      icon: Icons.account_balance_wallet_rounded,
      accentColor: Color(0xFF027DFD),
      imageAsset: 'assets/projects/npe.jpg',
      highlights: [
        'Instant scan-and-pay QR code workflow within closed-loop ecosystem',
        'Real-time wallet balance updates and ledger history',
        'Pin/session safeguards and clear payment confirmation screens',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'npe-shop',
      title: 'NPE Shop',
      company: 'Wenoxo Technology',
      shortDescription:
          'Product catalog and order management app built for store administrators.',
      fullDescription:
          'Merchant and admin companion app for the NPE ecosystem, enabling store managers to update product catalogs, manage pricing and stock, and fulfill incoming digital wallet orders.',
      techStack: ['Flutter', 'REST API', 'Provider', 'Inventory Management'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.ecommerce],
      domainBadge: 'E-commerce',
      icon: Icons.storefront_rounded,
      accentColor: Color(0xFF3B82F6),
      imageAsset: 'assets/projects/npe.jpg',
      highlights: [
        'Full product catalog CRUD with categories and stock toggles',
        'Incoming order queue with status transitions and payment verification',
        'Clean dashboard tailored for fast merchant operations',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'ideal-coaching',
      title: 'Ideal Coaching',
      company: 'Wenoxo Technology',
      shortDescription:
          'E-learning app with course purchases, timed quizzes, tasks, and scheduled exams.',
      fullDescription:
          'Comprehensive mobile learning platform featuring paid course enrollment, structured study tasks, timed interactive quizzes, and scheduled mock examinations with instant score analytics.',
      techStack: ['Flutter', 'REST API', 'Razorpay', 'Riverpod', 'Firebase'],
      filters: [ProjectFilter.wenoxo, ProjectFilter.utility, ProjectFilter.ecommerce],
      domainBadge: 'EdTech',
      icon: Icons.school_rounded,
      accentColor: Color(0xFF06B6D4),
      imageAsset: 'assets/projects/ideal_coaching.jpg',
      highlights: [
        'Course catalog and secure in-app course purchase flow',
        'Timed quizzes, daily study tasks, and scheduled exam engine',
        'Score breakdowns and progress tracking for students',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),

    // Vingreen Technology (5 projects)
    Project(
      id: 'themovers-customer',
      title: 'TheMovers Customer',
      company: 'Vingreen Technology',
      shortDescription:
          'Truck booking app with Google Maps route estimation, live tracking, and push notifications.',
      fullDescription:
          'On-demand logistics and truck booking app built for customers to schedule freight vehicles, preview routes on Google Maps, track active shipments live, and receive push alerts.',
      techStack: ['Flutter', 'Google Maps API', 'Firebase', 'Push Notifications', 'Riverpod'],
      filters: [ProjectFilter.vingreen, ProjectFilter.logistics],
      domainBadge: 'Logistics',
      icon: Icons.local_shipping_rounded,
      accentColor: Color(0xFF0EA5E9),
      imageAsset: 'assets/projects/the_movers.jpg',
      highlights: [
        'Interactive pickup/drop selection and route distance via Google Maps API',
        'Real-time truck location updates and trip milestone notifications',
        'Booking history and transparent fare estimation',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'themovers-fleetadmin',
      title: 'TheMovers FleetAdmin',
      company: 'Vingreen Technology',
      shortDescription:
          'Fleet management and driver allocation app for logistics dispatchers.',
      fullDescription:
          'Administrative dispatch and fleet control application enabling logistics coordinators to monitor vehicle availability, assign drivers to bookings, and oversee active trips.',
      techStack: ['Flutter', 'Google Maps API', 'REST API', 'Riverpod', 'Firebase'],
      filters: [ProjectFilter.vingreen, ProjectFilter.logistics],
      domainBadge: 'Logistics',
      icon: Icons.route_rounded,
      accentColor: Color(0xFF2563EB),
      imageAsset: 'assets/projects/the_movers.jpg',
      highlights: [
        'Driver allocation and vehicle assignment workflow',
        'Live fleet status monitoring across active logistics routes',
        'Real-time backend sync across customer and dispatcher modules',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'meditation-app',
      title: 'Meditation App',
      company: 'Vingreen Technology',
      shortDescription:
          'Mindfulness app using SQFlite local storage with countdown timers and audio alerts.',
      fullDescription:
          'Calming wellness and meditation utility storing session logs locally in SQFlite, complete with customizable countdown timers and gentle audio chime alerts.',
      techStack: ['Flutter', 'SQFlite', 'Audio Playback', 'Provider'],
      filters: [ProjectFilter.vingreen, ProjectFilter.utility],
      domainBadge: 'Health & Wellness',
      icon: Icons.self_improvement_rounded,
      accentColor: Color(0xFF14B8A6),
      imageAsset: 'assets/projects/meditation_app.jpg',
      highlights: [
        'Offline session history persisted locally via SQFlite',
        'Precision countdown timer with completion audio alerts',
        'Minimal, distraction-free UI focused on calm usability',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'clinical-assessment',
      title: 'Clinical Assessment App',
      company: 'Vingreen Technology',
      shortDescription:
          'Healthcare screening app capturing student profiles, camera inputs, and disease score prediction.',
      fullDescription:
          'Field-ready healthcare assessment mobile application storing student health profiles in SQFlite, capturing camera observations, and computing structured disease risk scores.',
      techStack: ['Flutter', 'SQFlite', 'Camera API', 'Dart', 'Riverpod'],
      filters: [ProjectFilter.vingreen, ProjectFilter.utility],
      domainBadge: 'Healthcare',
      icon: Icons.medical_services_rounded,
      accentColor: Color(0xFFF43F5E),
      imageAsset: 'assets/projects/clinical_assessment.jpg',
      highlights: [
        'Structured student intake and offline-safe SQFlite persistence',
        'Integrated camera capture for clinical documentation',
        'Automated disease score prediction and screening summary',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
    Project(
      id: 'travel-tracker',
      title: 'Travel Tracker App',
      company: 'Vingreen Technology',
      shortDescription:
          'Background GPS travel companion with destination proximity alerts and music playback.',
      fullDescription:
          'Location-aware travel utility running persistent background GPS tracking to trigger destination arrival alerts while offering integrated in-journey music playback.',
      techStack: ['Flutter', 'Background Services', 'GPS Tracking', 'Audio Player', 'Dart'],
      filters: [ProjectFilter.vingreen, ProjectFilter.logistics, ProjectFilter.utility],
      domainBadge: 'Utility / GPS',
      icon: Icons.explore_rounded,
      accentColor: Color(0xFF8B5CF6),
      imageAsset: 'assets/projects/travel_tracker.jpg',
      highlights: [
        'Continuous background location service for reliable trip monitoring',
        'Geofenced destination alerts so travelers never miss a stop',
        'Built-in audio playback controls during active journeys',
      ],
      githubUrl: 'https://github.com/ganeshmaniani',
    ),
  ];

  static const List<Education> educations = [
    Education(
      degree: 'MCA (Master of Computer Applications)',
      period: '2021 – 2023',
      institution: 'Kamaraj College, Tuticorin',
      university: 'Manonmaniam Sundaranar University',
      score: '85%',
      icon: Icons.school_rounded,
    ),
    Education(
      degree: 'B.Sc. Computer Science',
      period: '2018 – 2021',
      institution: 'Noorul Islam College, Kanyakumari',
      university: 'Manonmaniam Sundaranar University',
      score: '84%',
      icon: Icons.computer_rounded,
    ),
    Education(
      degree: 'HSC (Higher Secondary Certificate)',
      period: '2017 – 2018',
      institution: 'St. Ignatius Hr. Sec. School',
      university: 'Tamil Nadu State Board',
      score: '62%',
      icon: Icons.menu_book_rounded,
    ),
    Education(
      degree: 'SSLC (Secondary School Leaving Certificate)',
      period: '2015 – 2016',
      institution: 'St. Ignatius Hr. Sec. School',
      university: 'Tamil Nadu State Board',
      score: '91%',
      icon: Icons.workspace_premium_rounded,
    ),
  ];

  static const List<Certification> certifications = [
    Certification(
      title: 'Programming in C',
      issuer: 'Ves Computer',
      description:
          'Foundational certification covering structured programming, memory concepts, pointers, and algorithmic problem solving in C.',
      icon: Icons.verified_rounded,
    ),
  ];
}
