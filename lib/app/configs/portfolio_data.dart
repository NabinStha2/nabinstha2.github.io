import 'package:my_portfolio/app/data/model/portfolio_models.dart';

abstract final class PortfolioData {
  static const resumeAssetPath = 'assets/pdf/Resume.pdf';

  static const profile = PortfolioProfile(
    name: 'Nabin Shrestha',
    role: 'Software Engineer / Flutter Developer',
    location: 'Kogarah, Sydney, Australia',
    email: 'nabinstha246@gmail.com',
    phone: '+61 452 227 584',
    linkedInUrl: 'https://linkedin.com/in/nabin-shrestha-80016022a',
    githubUrl: 'https://github.com/NabinStha2',
    introduction:
        'I build thoughtful, reliable mobile applications with Flutter, supported by experience in Android development with Kotlin and backend development with Java and Spring Boot.',
    about:
        'I am a software engineer and Flutter developer with professional experience building and deploying applications for iOS and Android. My work has included REST API and payment integrations, push notifications, real-time functionality, BLoC architecture, reusable widgets, debugging, and performance optimisation. I also have experience with Kotlin and Java and continue to broaden my software engineering knowledge through postgraduate study in information technology and cybersecurity.',
  );

  static const highlights = <String>[
    'Cross-platform iOS & Android development',
    'BLoC architecture & reusable widgets',
    'REST APIs, payments & push notifications',
    'Real-time features, debugging & optimisation',
  ];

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
    PortfolioSkillGroup(
      name: 'Database',
      skills: ['MySQL', 'MongoDB'],
    ),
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
      screenshots: [
        'assets/images/store/meropadhai_1.jpg',
        'assets/images/store/meropadhai_2.jpg'
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.meropadhai.clinchtech&hl=en_AU&pli=1',
      description:
          'A digital learning platform bringing curriculum-based study resources to school and college students in Nepal.',
      features: [
        'Video lessons and multimedia presentations',
        'Chapter-wise notes, questions, and quizzes',
        'Academic and examination preparation resources'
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
      screenshots: [
        'assets/images/store/enirman_1.png',
        'assets/images/store/enirman_2.png'
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.theyetilabs.enirman&hl=en_AU',
      description:
          'A home-construction platform connecting clients, architects, and builders through shared project updates and communication.',
      features: [
        'Construction progress and daily site updates',
        'Visibility into financial milestones and material deliveries',
        'Feedback and collaboration between project stakeholders'
      ],
    ),
    PortfolioProject(
      name: 'Krishi Connect',
      screenshots: [
        'assets/images/store/krishi_connect_1.png',
        'assets/images/store/krishi_connect_2.png'
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.theyetilabs.krishiconnect&hl=en_AU',
      description:
          'An agricultural platform connecting farmers, agrovet businesses, and consumers with nearby farms, resources, and markets.',
      features: [
        'Farmer and business profiles',
        'Agricultural product marketplace',
        'Location-based discovery of nearby farms'
      ],
      verifiedTechnologies: ['Google Maps'],
    ),
    PortfolioProject(
      name: 'Rojgar',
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
        'assets/images/store/nepal_edu_2.jpg'
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.yetilabs.nepaledu&hl=en_AU',
      description:
          'An online learning platform providing educational resources, including videos and textbooks.',
      features: [
        'Recorded lessons covering school syllabuses',
        'Textbooks and supplementary study materials',
        'Digital access to educational resources'
      ],
    ),
    PortfolioProject(
      name: 'Moments',
      githubUrl: 'https://github.com/NabinStha2/Moments',
      description:
          'A social networking application for sharing photos, statuses, comments, and likes.',
      features: [
        'Photo and status sharing',
        'Comments and likes',
        'Real-time chat'
      ],
      verifiedTechnologies: ['Socket.IO'],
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
        'assets/images/store/bhumi_sewa_2.png'
      ],
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.theyetilabs.bhumiSewa&hl=en_AU',
      description:
          'A sustainability app helping people understand their carbon footprint and support environmental offset projects.',
      features: [
        'Estimate emissions from travel, food, energy, and waste',
        'Explore environmental offset initiatives',
        'Set emissions-reduction goals and track progress'
      ],
      // TODO: Confirm the implementation technologies and personal contribution.
    ),
    PortfolioProject(
      name: 'Enirman Engineer',
      screenshots: [
        'assets/images/store/enirman_engineer_1.jpg',
        'assets/images/store/enirman_engineer_2.jpg'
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
        'Daily progress reports'
      ],
      // TODO: Confirm the implementation technologies and personal contribution.
    ),
  ];
}
