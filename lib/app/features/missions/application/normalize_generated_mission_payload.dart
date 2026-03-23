import 'package:gotd/app/features/missions/application/validate_generated_mission_payload.dart';

Map<String, dynamic> normalizeGeneratedMissionPayload(
  Map<String, dynamic> payload, {
  required String generatedItemId,
  required bool forceNoRequirements,
}) {
  return validateGeneratedMissionPayload(
    payload,
    generatedItemId: generatedItemId,
    forceNoRequirements: forceNoRequirements,
  );
}
