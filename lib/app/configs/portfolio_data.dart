import 'package:my_portfolio/app/data/model/portfolio_models.dart';

abstract final class PortfolioData {
  static const resumeAssetPath = 'assets/pdf/Nabin_Shrestha_Resume.pdf';

  static const profile = PortfolioProfile(
    name: 'Nabin Shrestha',
    role: 'Software Engineer',
    location: 'Kogarah, Sydney, Australia',
    email: 'nabinstha246@gmail.com',
    phone: '+61 452 227 584',
    linkedInUrl: 'https://linkedin.com/in/nabin-shrestha-80016022a',
    githubUrl: 'https://github.com/NabinStha2',
    introduction:
        'I build cross-platform applications with Flutter, native Android interfaces with Kotlin and Jetpack Compose, and backend APIs with Java and Spring Boot.',
    about:
        'I am a Sydney-based software engineer with professional experience building and deploying Flutter applications for iOS and Android. My work has included REST API and payment integrations, push notifications, real-time functionality, BLoC architecture, reusable widgets, debugging, and performance optimisation. Beyond Flutter, I work with Kotlin and Jetpack Compose for native Android, and Java and Spring Boot for backend development. My postgraduate study in information technology and cybersecurity broadens how I think about software and the systems around it.',
  );

  static const highlights = <String>[
    'Cross-platform iOS & Android development',
    'BLoC architecture & reusable widgets',
    'REST APIs, payments & push notifications',
    'Real-time features, debugging & optimisation',
  ];

  // Curated for accessible product evidence and source code, not a ranking
  // or a claim of unverified project outcomes.
  static const featuredProjectNames = ['Mero Padhai', 'Enirman', 'Moments'];

  static const experiences = <PortfolioExperience>[
    PortfolioExperience(
      role: 'Senior Flutter Developer',
      company: 'MeroPadhai / Clinch Tech',
      period: 'Apr 2022 – Aug 2024',
      responsibilities: [
        'Built and deployed Flutter applications for iOS and Android, including an educational application with payment integration.',
        'Integrated REST APIs, push notifications, and real-time updates.',
        'Implemented complex features using BLoC architecture and contributed with native Java and Kotlin knowledge.',
      ],
    ),
    PortfolioExperience(
      role: 'Flutter Developer — Freelancing',
      company: 'Envision Nepal',
      period: 'Oct 2022 – Dec 2023',
      responsibilities: [
        'Implemented application interfaces and reusable custom Flutter widgets.',
        'Contributed to code reviews, debugging, and performance optimisation.',
      ],
    ),
    PortfolioExperience(
      role: 'Flutter Developer Intern',
      company: 'Black Tech',
      period: 'Jan 2022 – Mar 2022',
      responsibilities: [
        'Developed Flutter applications in a team alongside senior engineers.',
        'Implemented user interfaces, animations, and responsive layouts.',
      ],
    ),
  ];

  static const skillGroups = <PortfolioSkillGroup>[
    PortfolioSkillGroup(
      name: 'Mobile',
      // Jetpack Compose confirmed directly by Nabin alongside the resume.
      skills: ['Flutter', 'Dart', 'Kotlin', 'Jetpack Compose', 'Android'],
    ),
    PortfolioSkillGroup(
      name: 'Backend',
      skills: ['Java', 'Spring Boot', 'JDBC', 'Node.js'],
    ),
    PortfolioSkillGroup(name: 'Database', skills: ['MySQL', 'MongoDB']),
    PortfolioSkillGroup(
      name: 'Other',
      skills: ['Firebase', 'REST APIs', 'Git', 'GitHub', 'Python'],
    ),
  ];

  static const education = <PortfolioEducation>[
    PortfolioEducation(
      degree: 'Master of Information Technology in Professional Computing',
      major: 'Major: Cybersecurity',
      institution: 'Asia Pacific International College',
      period: '2024 – Present',
    ),
    PortfolioEducation(
      degree: "Bachelor's Degree in Computer Engineering",
      institution:
          'Tribhuvan University — Institute of Engineering, Paschimanchal Campus',
      period: '2018 – 2023',
    ),
  ];

  static const projects = <PortfolioProject>[
    PortfolioProject(
      name: 'Mero Padhai',
      caseStudy: ProjectCaseStudy(
        focus: 'Cross-platform learning',
        purpose:
            'Give students in Nepal access to curriculum-based lessons, study notes and examination preparation resources in one learning platform.',
        approach:
            'The Flutter application brings together video lessons, chapter-wise resources and quizzes for school and college study.',
        // TODO(Nabin): Confirm personal contributions, a technical challenge
        // and an evidenced outcome before publishing those sections.
      ),
      screenshotCaptions: [
        'Google Play promotional artwork introducing Mero Padhai.',
        'Learning introduction with a lesson preview and Get Started action.',
      ],
      screenshots: [
        'assets/images/store/meropadhai_1.jpg',
        'assets/images/store/meropadhai_2.jpg',
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.meropadhai.clinchtech&hl=en_AU&pli=1',
      description:
          'A digital learning platform bringing curriculum-based study resources to school and college students in Nepal.',
      features: [
        'Video lessons and multimedia presentations',
        'Chapter-wise notes, questions, and quizzes',
        'Academic and examination preparation resources',
      ],
      verifiedTechnologies: ['Flutter'],
    ),
    PortfolioProject(
      name: '1Sys',
      description:
          'A laundry management platform that connects users with nearby laundry services.',
      features: [
        'Find nearby laundries and compare services and prices',
        'Place orders, track laundry progress, and receive delivery',
      ],
    ),
    PortfolioProject(
      name: 'Enirman',
      caseStudy: ProjectCaseStudy(
        focus: 'Construction coordination',
        purpose:
            'Give clients, architects and builders a shared view of home-construction progress and project information.',
        approach:
            'The product groups milestones, daily site updates, documents and project communication. Its published dashboard preview shows milestone progress and daily construction updates.',
        // TODO(Nabin): Add your role, implementation decisions and outcome.
      ),
      screenshotCaptions: [
        'Enirman branding shown in its Google Play introduction preview.',
        'Project dashboard showing milestone progress, documents and daily site updates.',
      ],
      screenshots: [
        'assets/images/store/enirman_1.png',
        'assets/images/store/enirman_2.png',
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.theyetilabs.enirman&hl=en_AU',
      description:
          'A home-construction platform connecting clients, architects, and builders through shared project updates and communication.',
      features: [
        'Construction progress and daily site updates',
        'Visibility into financial milestones and material deliveries',
        'Feedback and collaboration between project stakeholders',
      ],
    ),
    PortfolioProject(
      name: 'Krishi Connect',
      screenshots: [
        'assets/images/store/krishi_connect_1.png',
        'assets/images/store/krishi_connect_2.png',
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.theyetilabs.krishiconnect&hl=en_AU',
      description:
          'An agricultural platform connecting farmers, agrovet businesses, and consumers with nearby farms, resources, and markets.',
      features: [
        'Farmer and business profiles',
        'Agricultural product marketplace',
        'Location-based discovery of nearby farms',
      ],
      verifiedTechnologies: ['Google Maps'],
    ),
    PortfolioProject(
      name: 'Rojgar',
      caseStudy: ProjectCaseStudy(
        focus: 'Full-stack job marketplace',
        purpose:
            'Connect clients and freelancers through job posting, bidding and collaboration in a web-based marketplace.',
        contributions: [
          'Developed the web-based job marketplace as a minor academic project.',
          'Created job posting and bidding functionality for client–freelancer collaboration.',
          'Integrated a payment gateway and developed ratings, reviews and profile management.',
        ],
        approach:
            'The repository separates a React frontend from a Node.js / Express backend. Its dependencies include Redux and Khalti checkout on the frontend, and Mongoose for MongoDB on the backend.',
        // Contributions above are explicitly listed in the supplied resume.
        // TODO(Nabin): Describe one implementation challenge and outcome.
      ),
      // Verified from the public frontend/backend package manifests.
      verifiedTechnologies: [
        'JavaScript',
        'React',
        'Node.js',
        'Express',
        'MongoDB',
      ],
      engineeringNotes: [
        'The repository separates a React web frontend from a Node.js / Express backend.',
        'The frontend declares Redux for state management and a Khalti checkout integration; the backend declares Mongoose for MongoDB.',
      ],
      githubUrl: 'https://github.com/NabinStha2/Rojgar',
      description: 'A web-based job marketplace for clients and freelancers.',
      features: [
        'Job posting and bidding',
        'Client and freelancer collaboration',
        'Secure payment gateway',
        'Ratings, reviews, and profile management',
      ],
    ),
    PortfolioProject(
      name: 'Nepal EDU',
      screenshots: [
        'assets/images/store/nepal_edu_1.jpg',
        'assets/images/store/nepal_edu_2.jpg',
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.yetilabs.nepaledu&hl=en_AU',
      description:
          'An online learning platform providing educational resources, including videos and textbooks.',
      features: [
        'Recorded lessons covering school syllabuses',
        'Textbooks and supplementary study materials',
        'Digital access to educational resources',
      ],
    ),
    PortfolioProject(
      name: 'Moments',
      caseStudy: ProjectCaseStudy(
        focus: 'Mobile and real-time backend',
        purpose:
            'Bring photo and status sharing, social interaction and real-time conversations into a social networking application.',
        approach:
            'The repository pairs a Flutter client with a Node.js / Express backend. BLoC dependencies support client state management, while Socket.IO dependencies on both sides support real-time communication.',
        // TODO(Nabin): Confirm which client/server features you implemented,
        // a concrete technical challenge and any supported outcome.
      ),
      githubUrl: 'https://github.com/NabinStha2/Moments',
      description:
          'A social networking application for sharing photos, statuses, comments, and likes.',
      features: [
        'Photo and status sharing',
        'Comments and likes',
        'Real-time chat',
      ],
      // Verified from pubspec.yaml and backend/package.json in the linked repo.
      verifiedTechnologies: [
        'Flutter',
        'Dart',
        'BLoC',
        'Node.js',
        'Express',
        'Socket.IO',
      ],
      engineeringNotes: [
        'The repository pairs a Flutter/Dart client with a Node.js / Express backend.',
        'BLoC is declared for client state management, with Socket.IO dependencies on both client and server for real-time communication.',
      ],
    ),
    PortfolioProject(
      name: 'GIS-Based Land Registration System',
      description:
          'A major academic project for representing land areas and supporting land-transfer functionality.',
      features: ['Mapping', 'Polygon and geospatial functionality'],
    ),
    PortfolioProject(
      name: 'Everest Gateway',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.clinchtech.everestbuzz&hl=en_GB',
      screenshots: [
        'assets/images/store/everest_gateway_1.png',
        'assets/images/store/everest_gateway_2.png',
      ],
      description:
          'Travel and tourism software for Everest-region treks, tours, and itineraries.',
    ),
    // Additional projects confirmed by Nabin; product features come from the
    // linked Google Play listings, not claims of sole feature ownership.
    PortfolioProject(
      name: 'Bhumi Sewa',
      screenshots: [
        'assets/images/store/bhumi_sewa_1.png',
        'assets/images/store/bhumi_sewa_2.png',
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.theyetilabs.bhumiSewa&hl=en_AU',
      description:
          'A sustainability app helping people understand their carbon footprint and support environmental offset projects.',
      features: [
        'Estimate emissions from travel, food, energy, and waste',
        'Explore environmental offset initiatives',
        'Set emissions-reduction goals and track progress',
      ],
      // TODO: Confirm the implementation technologies and personal contribution.
    ),
    PortfolioProject(
      name: 'Enirman Engineer',
      screenshots: [
        'assets/images/store/enirman_engineer_1.jpg',
        'assets/images/store/enirman_engineer_2.jpg',
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.theyetilabs.enirman.site.engineer&hl=en_AU',
      description:
          'A construction-management app for engineers to coordinate site activities, project milestones, materials, and reporting.',
      features: [
        'Site switching and architectural plan viewing',
        'Milestone and task management',
        'Team attendance and department chat',
        'Petty cash, receipts, and material orders',
        'Daily progress reports',
      ],
      // TODO: Confirm the implementation technologies and personal contribution.
    ),
  ];
}
