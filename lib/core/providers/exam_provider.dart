import 'package:flutter/material.dart';

enum ExamType { neet, fmge }

class ExamConfig {
  final String name;
  final String fullName;
  final String description;
  final IconData icon;
  final int totalQuestions;
  final int durationMinutes;
  final int maxScore;
  final String scoringPattern;
  final List<SubjectGroup> subjectGroups;

  const ExamConfig({
    required this.name,
    required this.fullName,
    required this.description,
    required this.icon,
    required this.totalQuestions,
    required this.durationMinutes,
    required this.maxScore,
    required this.scoringPattern,
    required this.subjectGroups,
  });

  List<ExamSubject> get allSubjects =>
      subjectGroups.expand((g) => g.subjects).toList();
}

class SubjectGroup {
  final String name;
  final List<ExamSubject> subjects;

  const SubjectGroup({required this.name, required this.subjects});
}

class ExamSubject {
  final String name;
  final String subtitle;
  final String iconName;
  final int questions;
  final double progress;
  final Color color;
  final Color lightColor;
  final List<Map<String, dynamic>> chapters;

  const ExamSubject({
    required this.name,
    required this.subtitle,
    required this.iconName,
    required this.questions,
    required this.progress,
    required this.color,
    required this.lightColor,
    required this.chapters,
  });
}

class ExamProvider extends ChangeNotifier {
  ExamType _examType = ExamType.neet;
  bool _examSelected = false;

  ExamType get examType => _examType;
  bool get examSelected => _examSelected;
  bool get isNeet => _examType == ExamType.neet;
  bool get isFmge => _examType == ExamType.fmge;

  ExamConfig get config => _examType == ExamType.neet ? neetConfig : fmgeConfig;

  void selectExam(ExamType type) {
    _examType = type;
    _examSelected = true;
    notifyListeners();
  }

  void switchExam() {
    _examType = _examType == ExamType.neet ? ExamType.fmge : ExamType.neet;
    notifyListeners();
  }

  // ─── NEET Config ──────────────────────────────────────────
  static const neetConfig = ExamConfig(
    name: 'NEET',
    fullName: 'National Eligibility cum Entrance Test',
    description: 'For MBBS & BDS admission in India',
    icon: Icons.school,
    totalQuestions: 200,
    durationMinutes: 200,
    maxScore: 720,
    scoringPattern: '+4 / -1',
    subjectGroups: [
      SubjectGroup(name: 'All Subjects', subjects: [
        ExamSubject(
          name: 'Biology', subtitle: 'Botany & Zoology', iconName: 'biotech',
          questions: 90, progress: 0.68, color: Color(0xFF22C55E), lightColor: Color(0xFFDCFCE7),
          chapters: [
            {'name': 'Cell Biology', 'progress': 0.85, 'topics': 12},
            {'name': 'Genetics', 'progress': 0.72, 'topics': 15},
            {'name': 'Human Physiology', 'progress': 0.60, 'topics': 18},
            {'name': 'Plant Physiology', 'progress': 0.45, 'topics': 10},
            {'name': 'Ecology', 'progress': 0.55, 'topics': 8},
            {'name': 'Evolution', 'progress': 0.78, 'topics': 6},
            {'name': 'Biotechnology', 'progress': 0.40, 'topics': 7},
            {'name': 'Animal Kingdom', 'progress': 0.65, 'topics': 14},
          ],
        ),
        ExamSubject(
          name: 'Chemistry', subtitle: 'Organic, Inorganic & Physical', iconName: 'science',
          questions: 45, progress: 0.52, color: Color(0xFF8B5CF6), lightColor: Color(0xFFEDE9FE),
          chapters: [
            {'name': 'Atomic Structure', 'progress': 0.90, 'topics': 8},
            {'name': 'Chemical Bonding', 'progress': 0.75, 'topics': 10},
            {'name': 'Thermodynamics', 'progress': 0.55, 'topics': 9},
            {'name': 'Organic Chemistry', 'progress': 0.42, 'topics': 20},
            {'name': 'Coordination Compounds', 'progress': 0.38, 'topics': 6},
            {'name': 'Electrochemistry', 'progress': 0.60, 'topics': 7},
          ],
        ),
        ExamSubject(
          name: 'Physics', subtitle: 'Mechanics, Optics & Modern', iconName: 'bolt',
          questions: 45, progress: 0.41, color: Color(0xFFF97316), lightColor: Color(0xFFFFF7ED),
          chapters: [
            {'name': 'Mechanics', 'progress': 0.70, 'topics': 15},
            {'name': 'Waves & Optics', 'progress': 0.55, 'topics': 12},
            {'name': 'Electrostatics', 'progress': 0.48, 'topics': 10},
            {'name': 'Current Electricity', 'progress': 0.35, 'topics': 8},
            {'name': 'Modern Physics', 'progress': 0.25, 'topics': 11},
          ],
        ),
      ]),
    ],
  );

  // ─── FMGE Config ──────────────────────────────────────────
  static const fmgeConfig = ExamConfig(
    name: 'FMGE',
    fullName: 'Foreign Medical Graduate Examination',
    description: 'MCI Screening Test for foreign MBBS graduates',
    icon: Icons.public,
    totalQuestions: 300,
    durationMinutes: 150,
    maxScore: 300,
    scoringPattern: '+1 / 0',
    subjectGroups: [
      SubjectGroup(name: 'Pre-Clinical', subjects: [
        ExamSubject(
          name: 'Anatomy', subtitle: 'Gross, Micro & Embryology', iconName: 'accessibility_new',
          questions: 20, progress: 0.55, color: Color(0xFFEF4444), lightColor: Color(0xFFFEE2E2),
          chapters: [
            {'name': 'Upper Limb', 'progress': 0.70, 'topics': 8},
            {'name': 'Lower Limb', 'progress': 0.60, 'topics': 8},
            {'name': 'Thorax', 'progress': 0.45, 'topics': 6},
            {'name': 'Abdomen', 'progress': 0.50, 'topics': 7},
            {'name': 'Head & Neck', 'progress': 0.55, 'topics': 10},
            {'name': 'Neuroanatomy', 'progress': 0.35, 'topics': 8},
            {'name': 'Embryology', 'progress': 0.40, 'topics': 5},
          ],
        ),
        ExamSubject(
          name: 'Physiology', subtitle: 'General & Systems', iconName: 'monitor_heart',
          questions: 20, progress: 0.48, color: Color(0xFF3B82F6), lightColor: Color(0xFFDBEAFE),
          chapters: [
            {'name': 'General Physiology', 'progress': 0.65, 'topics': 6},
            {'name': 'Blood', 'progress': 0.55, 'topics': 5},
            {'name': 'CVS', 'progress': 0.50, 'topics': 8},
            {'name': 'Respiratory', 'progress': 0.40, 'topics': 6},
            {'name': 'Renal', 'progress': 0.45, 'topics': 5},
            {'name': 'Endocrine', 'progress': 0.38, 'topics': 7},
          ],
        ),
        ExamSubject(
          name: 'Biochemistry', subtitle: 'Metabolism & Molecular', iconName: 'science',
          questions: 20, progress: 0.42, color: Color(0xFF8B5CF6), lightColor: Color(0xFFEDE9FE),
          chapters: [
            {'name': 'Enzymes', 'progress': 0.60, 'topics': 5},
            {'name': 'Carbohydrate Metabolism', 'progress': 0.50, 'topics': 6},
            {'name': 'Lipid Metabolism', 'progress': 0.40, 'topics': 5},
            {'name': 'Protein Metabolism', 'progress': 0.35, 'topics': 5},
            {'name': 'Molecular Biology', 'progress': 0.45, 'topics': 7},
          ],
        ),
      ]),
      SubjectGroup(name: 'Para-Clinical', subjects: [
        ExamSubject(
          name: 'Pathology', subtitle: 'General & Systemic', iconName: 'biotech',
          questions: 25, progress: 0.50, color: Color(0xFFEC4899), lightColor: Color(0xFFFCE7F3),
          chapters: [
            {'name': 'Cell Injury', 'progress': 0.65, 'topics': 5},
            {'name': 'Inflammation', 'progress': 0.55, 'topics': 6},
            {'name': 'Neoplasia', 'progress': 0.40, 'topics': 8},
            {'name': 'Hematology', 'progress': 0.50, 'topics': 7},
          ],
        ),
        ExamSubject(
          name: 'Pharmacology', subtitle: 'General & Clinical', iconName: 'medication',
          questions: 25, progress: 0.45, color: Color(0xFF14B8A6), lightColor: Color(0xFFCCFBF1),
          chapters: [
            {'name': 'General Pharmacology', 'progress': 0.60, 'topics': 6},
            {'name': 'ANS', 'progress': 0.50, 'topics': 5},
            {'name': 'CVS Drugs', 'progress': 0.40, 'topics': 6},
            {'name': 'Chemotherapy', 'progress': 0.35, 'topics': 8},
            {'name': 'CNS Drugs', 'progress': 0.45, 'topics': 7},
          ],
        ),
        ExamSubject(
          name: 'Microbiology', subtitle: 'Bacteriology, Virology & Parasitology', iconName: 'bug_report',
          questions: 20, progress: 0.38, color: Color(0xFF22C55E), lightColor: Color(0xFFDCFCE7),
          chapters: [
            {'name': 'General Bacteriology', 'progress': 0.55, 'topics': 6},
            {'name': 'Virology', 'progress': 0.45, 'topics': 7},
            {'name': 'Parasitology', 'progress': 0.35, 'topics': 5},
            {'name': 'Immunology', 'progress': 0.40, 'topics': 6},
          ],
        ),
        ExamSubject(
          name: 'Forensic Medicine', subtitle: 'FMT & Toxicology', iconName: 'gavel',
          questions: 10, progress: 0.30, color: Color(0xFF6366F1), lightColor: Color(0xFFE0E7FF),
          chapters: [
            {'name': 'Thanatology', 'progress': 0.40, 'topics': 4},
            {'name': 'Toxicology', 'progress': 0.35, 'topics': 5},
            {'name': 'Medical Jurisprudence', 'progress': 0.25, 'topics': 4},
          ],
        ),
      ]),
      SubjectGroup(name: 'Clinical', subjects: [
        ExamSubject(
          name: 'Medicine', subtitle: 'Internal Medicine', iconName: 'local_hospital',
          questions: 30, progress: 0.52, color: Color(0xFFF97316), lightColor: Color(0xFFFFF7ED),
          chapters: [
            {'name': 'Cardiology', 'progress': 0.60, 'topics': 8},
            {'name': 'Pulmonology', 'progress': 0.50, 'topics': 6},
            {'name': 'Gastroenterology', 'progress': 0.45, 'topics': 7},
            {'name': 'Nephrology', 'progress': 0.40, 'topics': 5},
            {'name': 'Endocrinology', 'progress': 0.35, 'topics': 6},
          ],
        ),
        ExamSubject(
          name: 'Surgery', subtitle: 'General & Specialties', iconName: 'cut',
          questions: 25, progress: 0.40, color: Color(0xFFEAB308), lightColor: Color(0xFFFEF9C3),
          chapters: [
            {'name': 'General Surgery', 'progress': 0.50, 'topics': 8},
            {'name': 'Urology', 'progress': 0.35, 'topics': 5},
            {'name': 'GI Surgery', 'progress': 0.40, 'topics': 6},
          ],
        ),
        ExamSubject(
          name: 'OBG', subtitle: 'Obstetrics & Gynecology', iconName: 'pregnant_woman',
          questions: 25, progress: 0.45, color: Color(0xFFDB2777), lightColor: Color(0xFFFCE7F3),
          chapters: [
            {'name': 'Normal Labor', 'progress': 0.55, 'topics': 5},
            {'name': 'High-risk Pregnancy', 'progress': 0.40, 'topics': 6},
            {'name': 'Gynecology', 'progress': 0.45, 'topics': 7},
          ],
        ),
        ExamSubject(
          name: 'Pediatrics', subtitle: 'Child Health', iconName: 'child_care',
          questions: 20, progress: 0.35, color: Color(0xFF06B6D4), lightColor: Color(0xFFCFFAFE),
          chapters: [
            {'name': 'Neonatology', 'progress': 0.45, 'topics': 5},
            {'name': 'Growth & Development', 'progress': 0.40, 'topics': 4},
            {'name': 'Infectious Diseases', 'progress': 0.35, 'topics': 6},
          ],
        ),
        ExamSubject(
          name: 'Ophthalmology', subtitle: 'Eye Diseases', iconName: 'visibility',
          questions: 10, progress: 0.42, color: Color(0xFF0EA5E9), lightColor: Color(0xFFE0F2FE),
          chapters: [
            {'name': 'Anterior Segment', 'progress': 0.50, 'topics': 5},
            {'name': 'Posterior Segment', 'progress': 0.40, 'topics': 4},
            {'name': 'Glaucoma', 'progress': 0.35, 'topics': 3},
          ],
        ),
        ExamSubject(
          name: 'ENT', subtitle: 'Ear, Nose & Throat', iconName: 'hearing',
          questions: 10, progress: 0.38, color: Color(0xFF84CC16), lightColor: Color(0xFFECFCCB),
          chapters: [
            {'name': 'Ear', 'progress': 0.45, 'topics': 4},
            {'name': 'Nose & PNS', 'progress': 0.35, 'topics': 4},
            {'name': 'Throat', 'progress': 0.30, 'topics': 3},
          ],
        ),
        ExamSubject(
          name: 'PSM', subtitle: 'Community Medicine', iconName: 'groups',
          questions: 20, progress: 0.40, color: Color(0xFF71717A), lightColor: Color(0xFFF4F4F5),
          chapters: [
            {'name': 'Epidemiology', 'progress': 0.50, 'topics': 6},
            {'name': 'Biostatistics', 'progress': 0.35, 'topics': 4},
            {'name': 'Health Programs', 'progress': 0.40, 'topics': 5},
            {'name': 'Nutrition', 'progress': 0.45, 'topics': 4},
          ],
        ),
      ]),
    ],
  );

  // ─── PYQ years per exam ──────────────────────────────────
  List<Map<String, dynamic>> get pyqYears => isNeet ? _neetPyqYears : _fmgePyqYears;

  static const _neetPyqYears = [
    {'year': 'NEET 2025', 'questions': 200, 'attempted': false},
    {'year': 'NEET 2024', 'questions': 200, 'attempted': true, 'score': 580},
    {'year': 'NEET 2023', 'questions': 200, 'attempted': true, 'score': 520},
    {'year': 'NEET 2022', 'questions': 200, 'attempted': false},
    {'year': 'NEET 2021', 'questions': 200, 'attempted': false},
  ];

  static const _fmgePyqYears = [
    {'year': 'FMGE Dec 2024', 'questions': 300, 'attempted': false},
    {'year': 'FMGE Jun 2024', 'questions': 300, 'attempted': true, 'score': 195},
    {'year': 'FMGE Dec 2023', 'questions': 300, 'attempted': true, 'score': 170},
    {'year': 'FMGE Jun 2023', 'questions': 300, 'attempted': false},
    {'year': 'FMGE Dec 2022', 'questions': 300, 'attempted': false},
  ];
}
