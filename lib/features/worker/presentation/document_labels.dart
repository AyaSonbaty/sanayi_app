import '../../../l10n/app_localizations.dart';
import '../domain/worker_models.dart';

/// اسم الوثيقة كامل (عنوان خانة الرفع).
String documentTitle(AppLocalizations l10n, DocumentType type) =>
    switch (type) {
      DocumentType.idFront => l10n.dtIdFront,
      DocumentType.idBack => l10n.dtIdBack,
      DocumentType.proof => l10n.dtProof,
    };

/// اسم مختصر (كروت المراجعة وقوايم الأدمن).
String documentShortTitle(AppLocalizations l10n, DocumentType type) =>
    switch (type) {
      DocumentType.idFront => l10n.dtIdFrontShort,
      DocumentType.idBack => l10n.dtIdBackShort,
      DocumentType.proof => l10n.dtProofShort,
    };
