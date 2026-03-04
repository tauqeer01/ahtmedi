class MockData {
  // User
  static const Map<String, dynamic> currentUser = {
    'name': 'Alex Johnson',
    'email': 'alex.johnson@email.com',
    'phone': '+91 98765 43210',
    'avatar': null,
    'grade': '12th',
    'targetYear': '2026',
    'subscription': 'Premium',
    'joinDate': '2025-06-15',
    'streak': 45,
    'totalQuizzes': 124,
    'totalStudyHours': 256.5,
    'rank': 342,
    'percentile': 95.4,
  };

  // Subjects
  static const List<Map<String, dynamic>> subjects = [
    {
      'name': 'Biology',
      'subtitle': 'Botany & Zoology',
      'icon': 'biotech',
      'questions': 45,
      'progress': 0.68,
      'color': 0xFF22C55E,
      'lightColor': 0xFFDCFCE7,
      'chapters': [
        {'name': 'Cell Biology', 'progress': 0.85, 'topics': 12},
        {'name': 'Genetics', 'progress': 0.72, 'topics': 15},
        {'name': 'Human Physiology', 'progress': 0.60, 'topics': 18},
        {'name': 'Plant Physiology', 'progress': 0.45, 'topics': 10},
        {'name': 'Ecology', 'progress': 0.55, 'topics': 8},
        {'name': 'Evolution', 'progress': 0.78, 'topics': 6},
        {'name': 'Biotechnology', 'progress': 0.40, 'topics': 7},
        {'name': 'Animal Kingdom', 'progress': 0.65, 'topics': 14},
      ],
    },
    {
      'name': 'Chemistry',
      'subtitle': 'Organic, Inorganic & Physical',
      'icon': 'science',
      'questions': 45,
      'progress': 0.52,
      'color': 0xFF8B5CF6,
      'lightColor': 0xFFEDE9FE,
      'chapters': [
        {'name': 'Atomic Structure', 'progress': 0.90, 'topics': 8},
        {'name': 'Chemical Bonding', 'progress': 0.75, 'topics': 10},
        {'name': 'Thermodynamics', 'progress': 0.55, 'topics': 9},
        {'name': 'Organic Chemistry', 'progress': 0.42, 'topics': 20},
        {'name': 'Coordination Compounds', 'progress': 0.38, 'topics': 6},
        {'name': 'Electrochemistry', 'progress': 0.60, 'topics': 7},
      ],
    },
    {
      'name': 'Physics',
      'subtitle': 'Mechanics, Optics & Modern Physics',
      'icon': 'bolt',
      'questions': 45,
      'progress': 0.41,
      'color': 0xFFF97316,
      'lightColor': 0xFFFFF7ED,
      'chapters': [
        {'name': 'Mechanics', 'progress': 0.70, 'topics': 15},
        {'name': 'Waves & Optics', 'progress': 0.55, 'topics': 12},
        {'name': 'Electrostatics', 'progress': 0.48, 'topics': 10},
        {'name': 'Current Electricity', 'progress': 0.35, 'topics': 8},
        {'name': 'Modern Physics', 'progress': 0.25, 'topics': 11},
        {'name': 'Thermodynamics', 'progress': 0.40, 'topics': 7},
      ],
    },
  ];

  // Weekly Goal
  static const Map<String, dynamic> weeklyGoal = {
    'target': 100,
    'completed': 70,
    'progress': 0.70,
    'message': 'Almost there! 30% more to reach your target.',
  };

  // Dashboard Stats
  static const Map<String, dynamic> dashboardStats = {
    'quizzesCompleted': 24,
    'studyTimeWeek': '12.5h',
    'accuracy': '78%',
    'questionsAttempted': 1240,
  };

  // Mock Tests
  static const List<Map<String, dynamic>> mockTests = [
    {
      'id': '1',
      'title': 'NEET Mock Test #01',
      'subject': 'Full Syllabus',
      'questions': 180,
      'duration': 180,
      'difficulty': 'Medium',
      'attempted': true,
      'score': 520,
      'maxScore': 720,
      'date': '2026-02-28',
    },
    {
      'id': '2',
      'title': 'NEET Mock Test #02',
      'subject': 'Full Syllabus',
      'questions': 180,
      'duration': 180,
      'difficulty': 'Hard',
      'attempted': true,
      'score': 480,
      'maxScore': 720,
      'date': '2026-02-25',
    },
    {
      'id': '3',
      'title': 'NEET Mock Test #03',
      'subject': 'Biology Focus',
      'questions': 90,
      'duration': 90,
      'difficulty': 'Medium',
      'attempted': false,
      'score': 0,
      'maxScore': 360,
      'date': null,
    },
    {
      'id': '4',
      'title': 'NEET Mock Test #04',
      'subject': 'Chemistry Focus',
      'questions': 90,
      'duration': 90,
      'difficulty': 'Easy',
      'attempted': false,
      'score': 0,
      'maxScore': 360,
      'date': null,
    },
    {
      'id': '5',
      'title': 'NEET Mock Test #05',
      'subject': 'Physics Focus',
      'questions': 90,
      'duration': 90,
      'difficulty': 'Hard',
      'attempted': false,
      'score': 0,
      'maxScore': 360,
      'date': null,
    },
  ];

  // Quiz Questions
  static const List<Map<String, dynamic>> quizQuestions = [
    {
      'id': 1,
      'question': 'Which of the following is the structural and functional unit of the kidney?',
      'options': ['Neuron', 'Nephron', 'Glomerulus', 'Bowman\'s capsule'],
      'correct': 1,
      'subject': 'Biology',
      'topic': 'Human Physiology',
      'explanation': 'Nephron is the basic structural and functional unit of the kidney. Each kidney contains approximately 1 million nephrons.',
    },
    {
      'id': 2,
      'question': 'The process of photosynthesis takes place in which organelle?',
      'options': ['Mitochondria', 'Ribosome', 'Chloroplast', 'Golgi apparatus'],
      'correct': 2,
      'subject': 'Biology',
      'topic': 'Plant Physiology',
      'explanation': 'Photosynthesis occurs in the chloroplasts, which contain chlorophyll pigments.',
    },
    {
      'id': 3,
      'question': 'What is the hybridization of carbon in methane (CH₄)?',
      'options': ['sp', 'sp²', 'sp³', 'sp³d'],
      'correct': 2,
      'subject': 'Chemistry',
      'topic': 'Chemical Bonding',
      'explanation': 'In methane, carbon forms 4 sigma bonds with hydrogen atoms. Hence, sp³ hybridization.',
    },
    {
      'id': 4,
      'question': 'Which law states that the total momentum of a closed system remains constant?',
      'options': ['Newton\'s First Law', 'Conservation of Energy', 'Conservation of Momentum', 'Newton\'s Third Law'],
      'correct': 2,
      'subject': 'Physics',
      'topic': 'Mechanics',
      'explanation': 'The law of conservation of momentum states that total momentum remains constant in the absence of external forces.',
    },
    {
      'id': 5,
      'question': 'DNA replication is:',
      'options': ['Conservative', 'Semi-conservative', 'Dispersive', 'Non-conservative'],
      'correct': 1,
      'subject': 'Biology',
      'topic': 'Genetics',
      'explanation': 'DNA replication is semi-conservative, as proven by Meselson and Stahl experiment.',
    },
    {
      'id': 6,
      'question': 'The pH of pure water at 25°C is:',
      'options': ['0', '1', '7', '14'],
      'correct': 2,
      'subject': 'Chemistry',
      'topic': 'Electrochemistry',
      'explanation': 'Pure water has equal concentration of H⁺ and OH⁻ ions, giving it a neutral pH of 7.',
    },
    {
      'id': 7,
      'question': 'The SI unit of electric current is:',
      'options': ['Volt', 'Ohm', 'Ampere', 'Watt'],
      'correct': 2,
      'subject': 'Physics',
      'topic': 'Current Electricity',
      'explanation': 'Ampere (A) is the SI unit of electric current, named after André-Marie Ampère.',
    },
    {
      'id': 8,
      'question': 'Which hormone is known as the \'emergency hormone\'?',
      'options': ['Insulin', 'Thyroxine', 'Adrenaline', 'Estrogen'],
      'correct': 2,
      'subject': 'Biology',
      'topic': 'Human Physiology',
      'explanation': 'Adrenaline (epinephrine) is known as the emergency hormone, secreted during stress or danger.',
    },
    {
      'id': 9,
      'question': 'Which of the following is an example of a Lewis acid?',
      'options': ['NH₃', 'BF₃', 'H₂O', 'NaOH'],
      'correct': 1,
      'subject': 'Chemistry',
      'topic': 'Chemical Bonding',
      'explanation': 'BF₃ is a Lewis acid as it has an incomplete octet and can accept a pair of electrons.',
    },
    {
      'id': 10,
      'question': 'The phenomenon of splitting of white light into seven colors is called:',
      'options': ['Reflection', 'Refraction', 'Dispersion', 'Diffraction'],
      'correct': 2,
      'subject': 'Physics',
      'topic': 'Waves & Optics',
      'explanation': 'Dispersion is the splitting of white light into its constituent colors when passed through a prism.',
    },
  ];

  // Leaderboard
  static const List<Map<String, dynamic>> leaderboard = [
    {'rank': 1, 'name': 'Priya Sharma', 'score': 698, 'avatar': 'P'},
    {'rank': 2, 'name': 'Rahul Verma', 'score': 685, 'avatar': 'R'},
    {'rank': 3, 'name': 'Sneha Patel', 'score': 672, 'avatar': 'S'},
    {'rank': 4, 'name': 'Arjun Reddy', 'score': 665, 'avatar': 'A'},
    {'rank': 5, 'name': 'Kavita Singh', 'score': 658, 'avatar': 'K'},
    {'rank': 6, 'name': 'Mohammad Ali', 'score': 650, 'avatar': 'M'},
    {'rank': 7, 'name': 'Deepika Nair', 'score': 645, 'avatar': 'D'},
    {'rank': 8, 'name': 'Vikram Joshi', 'score': 638, 'avatar': 'V'},
    {'rank': 9, 'name': 'Ananya Gupta', 'score': 630, 'avatar': 'A'},
    {'rank': 10, 'name': 'Rohan Mehta', 'score': 625, 'avatar': 'R'},
  ];

  // Performance Data
  static const List<Map<String, dynamic>> performanceHistory = [
    {'test': 'Mock Test #01', 'score': 520, 'maxScore': 720, 'date': '2026-02-28', 'accuracy': 0.82},
    {'test': 'Mock Test #02', 'score': 480, 'maxScore': 720, 'date': '2026-02-25', 'accuracy': 0.75},
    {'test': 'Chapter Test', 'score': 85, 'maxScore': 100, 'date': '2026-02-22', 'accuracy': 0.88},
    {'test': 'Mock Test #03', 'score': 450, 'maxScore': 720, 'date': '2026-02-18', 'accuracy': 0.70},
    {'test': 'Daily Quiz', 'score': 42, 'maxScore': 50, 'date': '2026-02-15', 'accuracy': 0.84},
  ];

  // Study Materials
  static const List<Map<String, dynamic>> studyMaterials = [
    {
      'id': '1',
      'title': 'Cell Biology - Complete Notes',
      'subject': 'Biology',
      'type': 'PDF',
      'pages': 45,
      'duration': null,
      'isDownloaded': true,
      'progress': 0.75,
    },
    {
      'id': '2',
      'title': 'Human Physiology Video Lectures',
      'subject': 'Biology',
      'type': 'Video',
      'pages': null,
      'duration': '2h 30m',
      'isDownloaded': false,
      'progress': 0.40,
    },
    {
      'id': '3',
      'title': 'Organic Chemistry Formulas',
      'subject': 'Chemistry',
      'type': 'PDF',
      'pages': 28,
      'duration': null,
      'isDownloaded': true,
      'progress': 0.60,
    },
    {
      'id': '4',
      'title': 'Mechanics Problem Solving',
      'subject': 'Physics',
      'type': 'Video',
      'pages': null,
      'duration': '1h 45m',
      'isDownloaded': false,
      'progress': 0.30,
    },
    {
      'id': '5',
      'title': 'Genetics & Evolution Notes',
      'subject': 'Biology',
      'type': 'PDF',
      'pages': 52,
      'duration': null,
      'isDownloaded': false,
      'progress': 0.20,
    },
    {
      'id': '6',
      'title': 'Electrochemistry Masterclass',
      'subject': 'Chemistry',
      'type': 'Video',
      'pages': null,
      'duration': '1h 15m',
      'isDownloaded': false,
      'progress': 0.0,
    },
  ];

  // Premium Plans
  static const List<Map<String, dynamic>> premiumPlans = [
    {
      'name': 'Monthly',
      'price': '₹499',
      'period': '/month',
      'features': ['All Mock Tests', 'Video Lectures', 'Study Materials', 'Basic Analytics'],
      'popular': false,
      'savings': null,
    },
    {
      'name': 'Quarterly',
      'price': '₹1,299',
      'period': '/3 months',
      'features': ['All Mock Tests', 'Video Lectures', 'Study Materials', 'Advanced Analytics', 'Doubt Resolution', 'Download Materials'],
      'popular': true,
      'savings': 'Save 13%',
    },
    {
      'name': 'Yearly',
      'price': '₹3,999',
      'period': '/year',
      'features': ['All Mock Tests', 'Video Lectures', 'Study Materials', 'Advanced Analytics', 'Doubt Resolution', 'Download Materials', '1-on-1 Mentoring', 'Priority Support'],
      'popular': false,
      'savings': 'Save 33%',
    },
  ];

  // Referrals
  static const Map<String, dynamic> referralData = {
    'code': 'ALEX2026',
    'totalReferrals': 8,
    'successfulReferrals': 5,
    'pendingReferrals': 3,
    'coinsEarned': 500,
    'referrals': [
      {'name': 'Riya Kapoor', 'status': 'active', 'date': '2026-02-15', 'coins': 100},
      {'name': 'Amit Kumar', 'status': 'active', 'date': '2026-02-10', 'coins': 100},
      {'name': 'Neha Sharma', 'status': 'active', 'date': '2026-02-05', 'coins': 100},
      {'name': 'Karan Patel', 'status': 'pending', 'date': '2026-02-28', 'coins': 0},
      {'name': 'Simran Kaur', 'status': 'active', 'date': '2026-01-20', 'coins': 100},
      {'name': 'Jay Mehta', 'status': 'pending', 'date': '2026-03-01', 'coins': 0},
      {'name': 'Fatima Khan', 'status': 'active', 'date': '2026-01-15', 'coins': 100},
      {'name': 'Varun Desai', 'status': 'pending', 'date': '2026-03-02', 'coins': 0},
    ],
  };

  // Daily Study Goals
  static const List<Map<String, dynamic>> dailyGoals = [
    {'task': 'Complete Biology Chapter 5', 'subject': 'Biology', 'duration': '45 min', 'completed': true},
    {'task': 'Solve 20 MCQs - Chemistry', 'subject': 'Chemistry', 'duration': '30 min', 'completed': true},
    {'task': 'Watch Physics Lecture', 'subject': 'Physics', 'duration': '1 hr', 'completed': false},
    {'task': 'Revise Organic Chemistry', 'subject': 'Chemistry', 'duration': '40 min', 'completed': false},
    {'task': 'Practice Mock Test', 'subject': 'All', 'duration': '3 hrs', 'completed': false},
  ];

  // Planner Schedule
  static const List<Map<String, dynamic>> weeklySchedule = [
    {'day': 'Monday', 'tasks': ['Biology Ch.5', 'Chemistry MCQs', 'Physics Lecture']},
    {'day': 'Tuesday', 'tasks': ['Mock Test #04', 'Review Solutions', 'Doubt Session']},
    {'day': 'Wednesday', 'tasks': ['Chemistry Ch.8', 'Biology Revision', 'Physics Problems']},
    {'day': 'Thursday', 'tasks': ['Biology Ch.6', 'Chemistry Lab', 'Mock Test Review']},
    {'day': 'Friday', 'tasks': ['Physics Ch.4', 'Biology MCQs', 'Chemistry Formulas']},
    {'day': 'Saturday', 'tasks': ['Full Mock Test', 'Analysis & Review', 'Weak Area Practice']},
    {'day': 'Sunday', 'tasks': ['Revision All Subjects', 'Doubt Clearing', 'Next Week Planning']},
  ];

  // Doubts
  static const List<Map<String, dynamic>> doubts = [
    {
      'id': '1',
      'question': 'How does the electron transport chain work in mitochondria?',
      'subject': 'Biology',
      'status': 'resolved',
      'date': '2026-02-28',
      'answer': 'The electron transport chain is a series of protein complexes...',
    },
    {
      'id': '2',
      'question': 'Explain SN1 vs SN2 reaction mechanism',
      'subject': 'Chemistry',
      'status': 'pending',
      'date': '2026-03-01',
      'answer': null,
    },
    {
      'id': '3',
      'question': 'Derivation of lens maker\'s formula',
      'subject': 'Physics',
      'status': 'resolved',
      'date': '2026-02-25',
      'answer': 'The lens maker\'s formula relates focal length to radii of curvature...',
    },
  ];

  // Activity Log
  static const List<Map<String, dynamic>> activities = [
    {'type': 'quiz', 'title': 'Completed Mock Test #01', 'time': '2 hours ago', 'icon': 'assignment_turned_in'},
    {'type': 'study', 'title': 'Read Cell Biology Chapter', 'time': '4 hours ago', 'icon': 'menu_book'},
    {'type': 'video', 'title': 'Watched Physics Lecture', 'time': '6 hours ago', 'icon': 'play_circle'},
    {'type': 'achievement', 'title': 'Earned 45-Day Streak Badge', 'time': '1 day ago', 'icon': 'emoji_events'},
    {'type': 'quiz', 'title': 'Completed Daily Quiz', 'time': '1 day ago', 'icon': 'quiz'},
    {'type': 'study', 'title': 'Revised Chemistry Formulas', 'time': '2 days ago', 'icon': 'science'},
  ];

  // Downloads
  static const List<Map<String, dynamic>> downloads = [
    {'title': 'Cell Biology Notes', 'subject': 'Biology', 'size': '2.4 MB', 'type': 'PDF', 'date': '2026-02-28'},
    {'title': 'Organic Chemistry Formulas', 'subject': 'Chemistry', 'size': '1.8 MB', 'type': 'PDF', 'date': '2026-02-25'},
    {'title': 'Mechanics Lecture #3', 'subject': 'Physics', 'size': '45 MB', 'type': 'Video', 'date': '2026-02-20'},
    {'title': 'Genetics Summary', 'subject': 'Biology', 'size': '1.2 MB', 'type': 'PDF', 'date': '2026-02-18'},
  ];

  // Bookmarked Questions
  static const List<Map<String, dynamic>> bookmarkedQuestions = [
    {
      'id': 1, 'question': 'Which of the following is the structural and functional unit of the kidney?',
      'options': ['Neuron', 'Nephron', 'Glomerulus', 'Bowman\'s capsule'], 'correct': 1,
      'subject': 'Biology', 'topic': 'Human Physiology', 'year': null,
      'explanation': 'Nephron is the basic structural and functional unit of the kidney.',
    },
    {
      'id': 3, 'question': 'What is the hybridization of carbon in methane (CH₄)?',
      'options': ['sp', 'sp²', 'sp³', 'sp³d'], 'correct': 2,
      'subject': 'Chemistry', 'topic': 'Chemical Bonding', 'year': 'NEET 2023',
      'explanation': 'In methane, carbon forms 4 sigma bonds. Hence, sp³ hybridization.',
    },
    {
      'id': 4, 'question': 'Which law states that total momentum of a closed system remains constant?',
      'options': ['Newton\'s First Law', 'Conservation of Energy', 'Conservation of Momentum', 'Newton\'s Third Law'], 'correct': 2,
      'subject': 'Physics', 'topic': 'Mechanics', 'year': 'NEET 2022',
      'explanation': 'The law of conservation of momentum states total momentum remains constant in absence of external forces.',
    },
  ];

  // Notifications
  static const List<Map<String, dynamic>> notifications = [
    {'id': '1', 'title': 'New Mock Test Available!', 'body': 'NEET Mock Test #06 with 180 questions is now live. Attempt it now!', 'type': 'test', 'time': '2 min ago', 'read': false},
    {'id': '2', 'title': '🔥 Streak Alert!', 'body': 'You\'re on a 45-day streak! Don\'t break it, complete today\'s quiz.', 'type': 'streak', 'time': '1 hr ago', 'read': false},
    {'id': '3', 'title': 'Daily Goal Reminder', 'body': 'You\'ve completed 2 of 5 daily goals. Keep going!', 'type': 'goal', 'time': '3 hrs ago', 'read': false},
    {'id': '4', 'title': 'New Video Lecture', 'body': 'Organic Chemistry: Reaction Mechanisms part 2 is now available.', 'type': 'content', 'time': '5 hrs ago', 'read': true},
    {'id': '5', 'title': 'Weekly Report Ready', 'body': 'Your weekly performance report is ready. Check your analytics.', 'type': 'analytics', 'time': '1 day ago', 'read': true},
    {'id': '6', 'title': 'Rank Improved!', 'body': 'You moved up 15 positions to Rank #342. Keep it up!', 'type': 'rank', 'time': '1 day ago', 'read': true},
    {'id': '7', 'title': 'Referral Bonus!', 'body': 'Riya Kapoor signed up using your code. 100 coins added!', 'type': 'referral', 'time': '2 days ago', 'read': true},
  ];

  // Previous Year Questions
  static const List<Map<String, dynamic>> pyqYears = [
    {'year': 'NEET 2025', 'questions': 200, 'attempted': false, 'subjects': {'Biology': 90, 'Chemistry': 45, 'Physics': 45}},
    {'year': 'NEET 2024', 'questions': 200, 'attempted': true, 'score': 580, 'subjects': {'Biology': 90, 'Chemistry': 45, 'Physics': 45}},
    {'year': 'NEET 2023', 'questions': 200, 'attempted': true, 'score': 520, 'subjects': {'Biology': 90, 'Chemistry': 45, 'Physics': 45}},
    {'year': 'NEET 2022', 'questions': 200, 'attempted': false, 'subjects': {'Biology': 90, 'Chemistry': 45, 'Physics': 45}},
    {'year': 'NEET 2021', 'questions': 200, 'attempted': false, 'subjects': {'Biology': 90, 'Chemistry': 45, 'Physics': 45}},
    {'year': 'NEET 2020', 'questions': 180, 'attempted': true, 'score': 490, 'subjects': {'Biology': 90, 'Chemistry': 45, 'Physics': 45}},
  ];

  static const List<Map<String, dynamic>> pyqQuestions = [
    {
      'id': 101, 'question': 'Restriction endonucleases are enzymes which cleave DNA at specific sites. They are used in genetic engineering. Which of the following is correct?',
      'options': ['They cut the DNA at random sites', 'They recognize palindromic sequences', 'They were first isolated from bacteriophages', 'They always produce blunt ends'],
      'correct': 1, 'subject': 'Biology', 'topic': 'Biotechnology', 'year': 'NEET 2024', 'difficulty': 'Medium',
      'explanation': 'Restriction endonucleases recognize specific palindromic nucleotide sequences in DNA.',
    },
    {
      'id': 102, 'question': 'Which of the following metal ions is a cofactor of carboxypeptidase?',
      'options': ['Mg²⁺', 'Zn²⁺', 'Cu²⁺', 'Fe²⁺'], 'correct': 1,
      'subject': 'Chemistry', 'topic': 'Coordination Compounds', 'year': 'NEET 2024', 'difficulty': 'Hard',
      'explanation': 'Zinc ion (Zn²⁺) acts as a cofactor for the enzyme carboxypeptidase A.',
    },
    {
      'id': 103, 'question': 'A ball is thrown vertically upward. At the highest point, its acceleration is:',
      'options': ['Zero', '9.8 m/s² upward', '9.8 m/s² downward', 'Infinite'],
      'correct': 2, 'subject': 'Physics', 'topic': 'Mechanics', 'year': 'NEET 2023', 'difficulty': 'Easy',
      'explanation': 'At the highest point, velocity is zero but acceleration due to gravity (9.8 m/s² downward) still acts.',
    },
    {
      'id': 104, 'question': 'The number of ATP molecules produced from one molecule of glucose during aerobic respiration is:',
      'options': ['36', '38', '30', '32'], 'correct': 0,
      'subject': 'Biology', 'topic': 'Cell Biology', 'year': 'NEET 2023', 'difficulty': 'Medium',
      'explanation': 'Complete aerobic oxidation of one glucose molecule yields a net gain of 36 ATP molecules.',
    },
    {
      'id': 105, 'question': 'The IUPAC name of CH₃-CH=CH-CHO is:',
      'options': ['But-2-enal', 'But-3-enal', '2-Butenal', 'Crotonaldehyde'],
      'correct': 0, 'subject': 'Chemistry', 'topic': 'Organic Chemistry', 'year': 'NEET 2022', 'difficulty': 'Medium',
      'explanation': 'The compound is named as But-2-enal according to IUPAC nomenclature.',
    },
  ];

  // Practice Topics (for chapter-wise practice)
  static const List<Map<String, dynamic>> practiceTopics = [
    {'subject': 'Biology', 'chapter': 'Cell Biology', 'topics': [
      {'name': 'Cell Structure', 'questions': 25, 'difficulty': 'Easy'},
      {'name': 'Cell Division', 'questions': 30, 'difficulty': 'Medium'},
      {'name': 'Cell Organelles', 'questions': 20, 'difficulty': 'Easy'},
      {'name': 'Transport Across Membrane', 'questions': 15, 'difficulty': 'Hard'},
    ]},
    {'subject': 'Biology', 'chapter': 'Genetics', 'topics': [
      {'name': 'Mendel\'s Laws', 'questions': 35, 'difficulty': 'Medium'},
      {'name': 'DNA Replication', 'questions': 20, 'difficulty': 'Hard'},
      {'name': 'Gene Expression', 'questions': 25, 'difficulty': 'Hard'},
      {'name': 'Genetic Disorders', 'questions': 15, 'difficulty': 'Medium'},
    ]},
    {'subject': 'Chemistry', 'chapter': 'Organic Chemistry', 'topics': [
      {'name': 'Hydrocarbons', 'questions': 30, 'difficulty': 'Medium'},
      {'name': 'Alcohols & Phenols', 'questions': 25, 'difficulty': 'Medium'},
      {'name': 'Aldehydes & Ketones', 'questions': 20, 'difficulty': 'Hard'},
      {'name': 'Reaction Mechanisms', 'questions': 35, 'difficulty': 'Hard'},
    ]},
    {'subject': 'Physics', 'chapter': 'Mechanics', 'topics': [
      {'name': 'Kinematics', 'questions': 30, 'difficulty': 'Easy'},
      {'name': 'Newton\'s Laws', 'questions': 25, 'difficulty': 'Medium'},
      {'name': 'Work & Energy', 'questions': 20, 'difficulty': 'Medium'},
      {'name': 'Rotational Motion', 'questions': 30, 'difficulty': 'Hard'},
    ]},
    {'subject': 'Physics', 'chapter': 'Waves & Optics', 'topics': [
      {'name': 'Wave Motion', 'questions': 20, 'difficulty': 'Easy'},
      {'name': 'Ray Optics', 'questions': 25, 'difficulty': 'Medium'},
      {'name': 'Wave Optics', 'questions': 15, 'difficulty': 'Hard'},
    ]},
  ];
}
