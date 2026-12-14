import 'package:glance_app/core/demo/demo_store.dart' show RiskLevel;
import 'package:glance_app/features/result/data/models/screening_result_model.dart';

/// One row of GET /v1/assessments (History tab).
class AssessmentSummaryModel {
  const AssessmentSummaryModel({
    required this.assessmentId,
    required this.sessionCode,
    required this.status,
    required this.patientCode,
    required this.patientName,
    required this.createdAt,
    this.riskLevelText,
    this.verdictStatus,
    this.topCondition,
    this.surfaceTypes = const [],
  });

  final String assessmentId;
  final String sessionCode; // PAT-20261121-001
  final String status;
  final String patientCode; // 6 characters
  final String patientName; // decrypted by the server
  final String? riskLevelText; // Low | Moderate | High (null until analysed)
  final String? verdictStatus; // Confirm | Reject | null
  final DateTime createdAt;

  /// Top predicted condition code, e.g. ANEMIA (null until analysed).
  final String? topCondition;

  /// Surfaces screened, e.g. [conjunctiva].
  final List<String> surfaceTypes;

  /// "PALMAR_ERYTHEMA" -> "Palmar erythema".
  String? get topConditionLabel => topCondition == null ? null : conditionLabel(topCondition!);

  RiskLevel? get risk => riskLevelFromApi(riskLevelText);
  bool get isCompleted => status == 'completed';

  factory AssessmentSummaryModel.fromJson(Map<String, dynamic> json) => AssessmentSummaryModel(
        assessmentId: json['assessment_id'].toString(),
        sessionCode: json['session_code']?.toString() ?? '',
        status: json['status']?.toString() ?? 'draft',
        patientCode: json['patient_code']?.toString() ?? '',
        patientName: json['patient_name']?.toString() ?? '',
        riskLevelText: json['risk_level']?.toString(),
        verdictStatus: json['verdict_status']?.toString(),
        topCondition: (json['top_condition'] as String?)?.toUpperCase(),
        surfaceTypes: [for (final s in (json['surface_types'] as List<dynamic>? ?? const [])) s.toString()],
        createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '')?.toLocal() ?? DateTime.now(),
      );
}
