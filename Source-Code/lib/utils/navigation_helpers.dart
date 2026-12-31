import 'package:material_ui/material_ui.dart';

import '../core/data/courta_data.dart';
import '../models/learning_item.dart';
import '../routes/app_routes.dart';

/// Opens the screen corresponding to a [LearningCategory].
void openCategory(BuildContext context, LearningCategory category) {
  if (category.id == CourtaData.rightsId) {
    Navigator.of(context).pushNamed(AppRoutes.legalRights);
    return;
  }
  if (category.id == CourtaData.responsibilitiesId) {
    Navigator.of(context).pushNamed(AppRoutes.responsibilities);
    return;
  }
  if (category.id == CourtaData.courtProcedureId) {
    Navigator.of(context).pushNamed(AppRoutes.courtProcedure);
    return;
  }
  Navigator.of(context).pushNamed(
    AppRoutes.categoryDetail,
    arguments: category,
  );
}

/// Opens the full detail page for a [LearningEntry].
void openTermDetail(BuildContext context, LearningEntry entry) {
  Navigator.of(context).pushNamed(
    AppRoutes.termDetail,
    arguments: entry,
  );
}

/// Opens the screen corresponding to a [LearningShortcut].
void openShortcut(BuildContext context, LearningShortcut shortcut) {
  switch (shortcut.target) {
    case ShortcutTarget.glossary:
      Navigator.of(context).pushNamed(AppRoutes.courtTerms);
    case ShortcutTarget.awareness:
      Navigator.of(context).pushNamed(AppRoutes.legalRights);
    case ShortcutTarget.quiz:
      Navigator.of(context).pushNamed(AppRoutes.quiz);
    case ShortcutTarget.scenarios:
      Navigator.of(context).pushNamed(AppRoutes.scenarios);
  }
}
