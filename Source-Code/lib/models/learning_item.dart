import 'package:material_ui/material_ui.dart';

/// Identifies which destination a learning shortcut opens.
enum ShortcutTarget {
  glossary,
  awareness,
  quiz,
  scenarios,
}

/// Top-level learning category displayed on the Home and Explore screens.
class LearningCategory {
  const LearningCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.summary,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final String summary;
}

/// Plain-language glossary term or legal guide entry inside a category.
class LearningEntry {
  const LearningEntry({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.tag,
    required this.description,
    required this.example,
  });

  final String id;
  final String categoryId;
  final String title;
  final String tag;
  final String description;
  final String example;
}

/// Actionable quick-launch tile displayed under Learning Shortcuts.
class LearningShortcut {
  const LearningShortcut({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.durationLabel,
    required this.icon,
    required this.accentColor,
    required this.target,
  });

  final String id;
  final String title;
  final String subtitle;
  final String durationLabel;
  final IconData icon;
  final Color accentColor;
  final ShortcutTarget target;
}

/// Multiple-choice question used in the interactive Legal Literacy Quiz.
class QuizQuestion {
  const QuizQuestion({
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// Bite-sized courtroom scenario with guided decision feedback.
class CourtScenario {
  const CourtScenario({
    required this.id,
    required this.title,
    required this.situation,
    required this.question,
    required this.options,
    required this.bestIndex,
    required this.outcome,
  });

  final String id;
  final String title;
  final String situation;
  final String question;
  final List<String> options;
  final int bestIndex;
  final String outcome;
}
