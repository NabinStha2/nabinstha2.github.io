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
      skills: ['Flutter', 'Dart', 'Kotlin', 'Android'],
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
      description:
          'An online schooling application providing educational services to students in Nepal.',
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
      description:
          'A software application designed to simplify the home-building process.',
    ),
    PortfolioProject(
      name: 'Krishi Connect',
      description:
          'A location-focused solution supporting connections between farmers, companies, and communities.',
      verifiedTechnologies: ['Google Maps'],
    ),
    PortfolioProject(
      name: 'Rojgar',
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
      description:
          'An online learning platform providing educational resources, including videos and textbooks.',
    ),
    PortfolioProject(
      name: 'Moments',
      description:
          'A social networking application for sharing photos, statuses, comments, and likes.',
      features: ['Real-time chat'],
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
      description:
          'Travel and tourism software for Everest-region treks, tours, and itineraries.',
    ),
  ];
}
