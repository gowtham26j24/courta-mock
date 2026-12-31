import 'package:material_ui/material_ui.dart';

import '../../models/learning_item.dart';
import '../../theme/app_colors.dart';

/// Curated offline-first educational content powering Courta.
abstract final class CourtaData {
  static const String courtBasicsId = 'court-basics';
  static const String legalTermsId = 'legal-terms';
  static const String rightsId = 'rights';
  static const String responsibilitiesId = 'responsibilities';
  static const String courtProcedureId = 'court-procedure';

  static const List<LearningCategory> categories = [
    LearningCategory(
      id: courtBasicsId,
      title: 'Court Basics',
      subtitle: 'Types & courtroom roles',
      icon: Icons.account_balance_rounded,
      accentColor: AppColors.primary,
      summary:
          'Understand how courts are structured, the difference between civil and criminal cases, and the key roles inside a courtroom.',
    ),
    LearningCategory(
      id: legalTermsId,
      title: 'Legal Terms',
      subtitle: 'Plain-language glossary',
      icon: Icons.gavel_rounded,
      accentColor: AppColors.secondary,
      summary:
          'Essential courtroom vocabulary explained clearly with real-world examples so hearings and legal notices are easy to follow.',
    ),
    LearningCategory(
      id: rightsId,
      title: 'Rights',
      subtitle: 'Core legal protections',
      icon: Icons.shield_outlined,
      accentColor: AppColors.success,
      summary:
          'Fundamental rights that protect individuals before, during, and after legal proceedings, including fair hearings and legal aid.',
    ),
    LearningCategory(
      id: responsibilitiesId,
      title: 'Responsibilities',
      subtitle: 'Civic & courtroom duties',
      icon: Icons.handshake_outlined,
      accentColor: AppColors.accent,
      summary:
          'Civic duties that keep the justice system fair and reliable, from respecting court orders to giving truthful testimony.',
    ),
    LearningCategory(
      id: courtProcedureId,
      title: 'Court Procedure',
      subtitle: 'How cases progress',
      icon: Icons.route_outlined,
      accentColor: AppColors.primary,
      summary:
          'A step-by-step look at how disputes and trials move from filing and notice through evidence, hearings, and final judgment.',
    ),
  ];

  static const List<LearningEntry> entries = [
    // Court Basics
    LearningEntry(
      id: 'basic-civil-vs-criminal',
      categoryId: courtBasicsId,
      title: 'Civil vs. Criminal Cases',
      tag: 'Overview',
      description:
          'Civil cases resolve disputes between people or organizations, while criminal cases address offenses against public law.',
      example:
          'A rental deposit disagreement is a civil matter; theft investigated by the state is a criminal matter.',
    ),
    LearningEntry(
      id: 'basic-courtroom-roles',
      categoryId: courtBasicsId,
      title: 'Key Courtroom Roles',
      tag: 'Roles',
      description:
          'Judges oversee fairness and rule on law, lawyers present arguments, clerks manage records, and witnesses share facts.',
      example:
          'The court clerk logs every filed document so both parties can review the official case file.',
    ),
    LearningEntry(
      id: 'basic-hierarchy',
      categoryId: courtBasicsId,
      title: 'Levels of Courts',
      tag: 'Structure',
      description:
          'Trial courts hear cases first, while appellate and supreme courts review decisions for legal or procedural errors.',
      example:
          'If a trial court misreads a statute, a party may request review from a higher appellate court.',
    ),

    // Legal Terms
    LearningEntry(
      id: 'term-affidavit',
      categoryId: legalTermsId,
      title: 'Affidavit',
      tag: 'Document',
      description:
          'A written statement of facts signed under oath, used as formal evidence in court proceedings.',
      example:
          'A witness submits a signed affidavit confirming the date a contract was delivered.',
    ),
    LearningEntry(
      id: 'term-plaintiff',
      categoryId: legalTermsId,
      title: 'Plaintiff',
      tag: 'Role',
      description:
          'The person or organization that initiates a civil lawsuit seeking a legal remedy.',
      example:
          'The homeowner acted as the plaintiff after a builder failed to complete paid repairs.',
    ),
    LearningEntry(
      id: 'term-defendant',
      categoryId: legalTermsId,
      title: 'Defendant',
      tag: 'Role',
      description:
          'The person or party accused of a crime or sued in a civil court case.',
      example:
          'The defendant responded to the claim with receipts proving the payment had been sent.',
    ),
    LearningEntry(
      id: 'term-jurisdiction',
      categoryId: legalTermsId,
      title: 'Jurisdiction',
      tag: 'Authority',
      description:
          'The official authority of a court to hear specific types of cases or disputes within a geographic area.',
      example:
          'A small-claims dispute must be filed in a court with jurisdiction over the relevant city.',
    ),
    LearningEntry(
      id: 'term-subpoena',
      categoryId: legalTermsId,
      title: 'Subpoena',
      tag: 'Order',
      description:
          'A formal court order requiring a person to appear in court or produce documents as evidence.',
      example:
          'The bank received a subpoena requesting account statements linked to the case.',
    ),
    LearningEntry(
      id: 'term-verdict',
      categoryId: legalTermsId,
      title: 'Verdict',
      tag: 'Decision',
      description:
          'The formal finding or decision reached at the end of a trial on the issues presented.',
      example:
          'After reviewing all testimony and documents, the court delivered a verdict for the claimant.',
    ),

    // Rights
    LearningEntry(
      id: 'right-fair-hearing',
      categoryId: rightsId,
      title: 'Right to a Fair Hearing',
      tag: 'Core Right',
      description:
          'Every person has the right to be heard impartially and to present their side before a decision is made.',
      example:
          'Courts schedule hearings so both sides receive notice and equal opportunity to speak.',
    ),
    LearningEntry(
      id: 'right-presumption',
      categoryId: rightsId,
      title: 'Presumption of Innocence',
      tag: 'Protection',
      description:
          'In criminal cases, the accused is considered innocent unless proven guilty according to law.',
      example:
          'The burden of proof rests with the prosecution rather than the accused person.',
    ),
    LearningEntry(
      id: 'right-legal-aid',
      categoryId: rightsId,
      title: 'Access to Legal Aid',
      tag: 'Support',
      description:
          'Eligible individuals who cannot afford private counsel may seek free or subsidized legal representation.',
      example:
          'A citizen facing a tenancy dispute contacts the local legal services office for guidance.',
    ),

    // Responsibilities
    LearningEntry(
      id: 'resp-truthful-testimony',
      categoryId: responsibilitiesId,
      title: 'Truthful Testimony',
      tag: 'Civic Duty',
      description:
          'Witnesses summoned by a court are expected to give honest, accurate accounts to aid justice.',
      example:
          'Sharing exact facts helps judges reach fair outcomes based on reliable evidence.',
    ),
    LearningEntry(
      id: 'resp-respect-orders',
      categoryId: responsibilitiesId,
      title: 'Respecting Court Orders',
      tag: 'Compliance',
      description:
          'Parties involved in a case must comply with lawful orders, deadlines, and courtroom etiquette.',
      example:
          'Submitting requested documents on time prevents delays and potential penalties.',
    ),
    LearningEntry(
      id: 'resp-written-records',
      categoryId: responsibilitiesId,
      title: 'Keeping Written Records',
      tag: 'Preparedness',
      description:
          'Dated contracts, messages, and receipts serve as reliable proof if a disagreement escalates later.',
      example:
          'Saving rental agreement emails helps clarify deposit refund terms when moving out.',
    ),

    // Court Procedure
    LearningEntry(
      id: 'proc-filing',
      categoryId: courtProcedureId,
      title: '1. Filing & Notice',
      tag: 'Stage 1',
      description:
          'A case begins when a formal complaint is filed and the opposing party receives official notice.',
      example:
          'Notice gives the other party a fair chance to prepare a response and gather documents.',
    ),
    LearningEntry(
      id: 'proc-evidence',
      categoryId: courtProcedureId,
      title: '2. Evidence & Hearings',
      tag: 'Stage 2',
      description:
          'Both sides present documents, witness testimony, and legal arguments before the judge.',
      example:
          'Each party may ask questions during cross-examination to test the accuracy of statements.',
    ),
    LearningEntry(
      id: 'proc-judgment',
      categoryId: courtProcedureId,
      title: '3. Judgment & Appeal',
      tag: 'Stage 3',
      description:
          'The court issues a reasoned judgment; a party who spots a legal error may request review by a higher court.',
      example:
          'Appeals must usually be submitted within strict statutory deadlines after the order.',
    ),
  ];

  static const List<LearningShortcut> shortcuts = [
    LearningShortcut(
      id: 'shortcut-glossary',
      title: 'Glossary A–Z',
      subtitle: 'Quick lookup of legal terms & examples',
      durationLabel: '6 terms',
      icon: Icons.menu_book_rounded,
      accentColor: AppColors.primary,
      target: ShortcutTarget.glossary,
    ),
    LearningShortcut(
      id: 'shortcut-quiz',
      title: 'Daily Quiz',
      subtitle: 'Test your knowledge in 5 quick questions',
      durationLabel: '3 min',
      icon: Icons.quiz_outlined,
      accentColor: AppColors.accent,
      target: ShortcutTarget.quiz,
    ),
    LearningShortcut(
      id: 'shortcut-scenarios',
      title: 'Case Scenarios',
      subtitle: 'Practice real-world courtroom decisions',
      durationLabel: '3 cases',
      icon: Icons.forum_outlined,
      accentColor: AppColors.secondary,
      target: ShortcutTarget.scenarios,
    ),
    LearningShortcut(
      id: 'shortcut-awareness',
      title: 'Legal Rights Guide',
      subtitle: 'Understand core protections & aid',
      durationLabel: '3 guides',
      icon: Icons.verified_user_outlined,
      accentColor: AppColors.success,
      target: ShortcutTarget.awareness,
    ),
  ];

  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      prompt: 'What is a written statement of facts signed under oath?',
      options: ['Subpoena', 'Affidavit', 'Verdict', 'Appeal'],
      correctIndex: 1,
      explanation:
          'An affidavit is a sworn written statement submitted as formal evidence in court.',
    ),
    QuizQuestion(
      prompt: 'Who initiates a civil lawsuit seeking a legal remedy?',
      options: ['Defendant', 'Bailiff', 'Plaintiff', 'Witness'],
      correctIndex: 2,
      explanation:
          'The plaintiff files the claim in a civil dispute; the defendant responds to it.',
    ),
    QuizQuestion(
      prompt: 'What does a court’s "jurisdiction" describe?',
      options: [
        'Its authority to hear specific cases',
        'The length of a trial',
        'A witness fee schedule',
        'The size of the courtroom',
      ],
      correctIndex: 0,
      explanation:
          'Jurisdiction defines the types of disputes and geographic area a court may legally decide.',
    ),
    QuizQuestion(
      prompt: 'Which court order requires someone to appear or share documents?',
      options: ['Precedent', 'Affidavit', 'Subpoena', 'Injunction'],
      correctIndex: 2,
      explanation:
          'A subpoena compels a witness to attend a hearing or produce relevant records.',
    ),
    QuizQuestion(
      prompt: 'In criminal trials, who carries the burden of proof?',
      options: [
        'The court clerk',
        'The accused person',
        'The prosecution',
        'The courtroom audience',
      ],
      correctIndex: 2,
      explanation:
          'Under the presumption of innocence, the prosecution must prove guilt according to law.',
    ),
  ];

  static const List<CourtScenario> scenarios = [
    CourtScenario(
      id: 'scenario-notice',
      title: 'Receiving an Official Notice',
      situation:
          'A tenant receives a formal written claim about an unpaid deposit dispute from a local civil court.',
      question: 'What is the most effective first step?',
      options: [
        'Ignore the notice until a second letter arrives',
        'Gather receipts, lease messages, and prepare a timely response',
        'Delete old emails to avoid confusion',
      ],
      bestIndex: 1,
      outcome:
          'Responding within the deadline with organized written records protects your right to a fair hearing.',
    ),
    CourtScenario(
      id: 'scenario-subpoena',
      title: 'Summoned as a Witness',
      situation:
          'You witnessed a minor traffic incident and later receive a subpoena asking you to share what you saw.',
      question: 'How should you approach your testimony?',
      options: [
        'State only the facts you clearly remember, honestly',
        'Guess details so the story sounds complete',
        'Ask a friend to attend in your place',
      ],
      bestIndex: 0,
      outcome:
          'Courts rely on truthful, firsthand facts; saying "I do not recall" when unsure is completely proper.',
    ),
    CourtScenario(
      id: 'scenario-appeal',
      title: 'Disagreeing with a Ruling',
      situation:
          'After a trial ends, one party believes the judge applied the wrong legal standard to a document.',
      question: 'Which legal path addresses a possible error of law?',
      options: [
        'Filing an appeal to a higher court within the deadline',
        'Refusing to follow the court order',
        'Starting the exact same case silently in another city',
      ],
      bestIndex: 0,
      outcome:
          'An appeal asks a higher court to review the ruling for legal or procedural errors within the allowed timeframe.',
    ),
  ];

  /// Returns entries belonging to a specific [categoryId].
  static List<LearningEntry> entriesForCategory(String categoryId) {
    return entries.where((e) => e.categoryId == categoryId).toList();
  }

  /// Searches entries by name, tag, description, or example keywords.
  static List<LearningEntry> searchEntries(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return entries;
    return entries.where((e) {
      return e.title.toLowerCase().contains(normalized) ||
          e.tag.toLowerCase().contains(normalized) ||
          e.description.toLowerCase().contains(normalized) ||
          e.example.toLowerCase().contains(normalized);
    }).toList();
  }

  /// Looks up a [LearningCategory] by its unique [id].
  static LearningCategory categoryById(String id) {
    return categories.firstWhere(
      (c) => c.id == id,
      orElse: () => categories.first,
    );
  }

  /// Featured spotlight term shown on the Home Screen (rotates daily).
  static LearningEntry get termOfTheDay => dailyTermForDate(DateTime.now());

  /// Returns a deterministic daily court term for [date] plus optional [offset].
  static LearningEntry dailyTermForDate(DateTime date, {int offset = 0}) {
    final terms = entriesForCategory(legalTermsId);
    if (terms.isEmpty) return entries.first;
    final dayOfYear = date.difference(DateTime(date.year, 1, 1)).inDays;
    final index = (dayOfYear + offset).abs() % terms.length;
    return terms[index];
  }
}
