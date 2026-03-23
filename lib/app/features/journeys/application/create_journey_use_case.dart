import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/roadmap_detail_model.dart';
import 'package:gotd/app/data/models/subtheme_model.dart';
import 'package:gotd/app/features/journeys/domain/contracts/journey_creation_contracts.dart';

typedef JourneyDelay = Future<void> Function(Duration duration);

class CreateJourneyParams {
  const CreateJourneyParams({
    required this.userId,
    required this.tema,
    required this.descricao,
  });

  final String userId;
  final String tema;
  final String descricao;
}

class CreateJourneyResult {
  const CreateJourneyResult({
    required this.roadmapId,
    required this.subthemes,
  });

  final String roadmapId;
  final List<SubthemeModel> subthemes;
}

/// Centraliza a criação de jornadas para reduzir regra de negócio no controller.
class CreateJourneyUseCase {
  CreateJourneyUseCase({
    required JourneyPersistenceGateway journeyPersistenceGateway,
    required JourneyGenerationGateway journeyGenerationGateway,
    required JourneyAnalyticsGateway journeyAnalyticsGateway,
    JourneyDelay delay = _defaultDelay,
  })  : _journeyPersistenceGateway = journeyPersistenceGateway,
        _journeyGenerationGateway = journeyGenerationGateway,
        _journeyAnalyticsGateway = journeyAnalyticsGateway,
        _delay = delay;

  final JourneyPersistenceGateway _journeyPersistenceGateway;
  final JourneyGenerationGateway _journeyGenerationGateway;
  final JourneyAnalyticsGateway _journeyAnalyticsGateway;
  final JourneyDelay _delay;

  static Future<void> _defaultDelay(Duration duration) =>
      Future<void>.delayed(duration);

  Future<CreateJourneyResult> call(CreateJourneyParams params) async {
    final subthemes = await _journeyGenerationGateway.generateRoadmapStructure(
      params.tema,
      params.descricao,
    );

    final roadmapId = await _journeyPersistenceGateway.addRoadmap(
      params.userId,
      params.tema,
      params.descricao,
    );

    try {
      String? previousMissionIdForChain;

      for (final subtheme in subthemes) {
        for (final appendix in subtheme.apendices) {
          await _delay(const Duration(milliseconds: 1500));

          final generatedMission =
              await _journeyGenerationGateway.generateAppendixMission(
            params.tema,
            subtheme.nome,
            appendix.titulo,
          );

          final missionToSave = MissionModel(
            id: '',
            titulo: generatedMission.titulo,
            descricaoReal: generatedMission.descricaoReal,
            descricaoFantasia: generatedMission.descricaoFantasia,
            dialogos: generatedMission.dialogos,
            atributosDND: generatedMission.atributosDND,
            itemRecompensa: generatedMission.itemRecompensa,
            xp: generatedMission.xp,
            itemRequisito: generatedMission.itemRequisito,
            previousMissionId: previousMissionIdForChain,
            dificuldade: generatedMission.dificuldade,
            status: generatedMission.status,
            narrativa: generatedMission.narrativa,
            concluida: false,
          );

          final newMissionId = await _journeyPersistenceGateway.addMissionToRoadmap(
            params.userId,
            roadmapId,
            missionToSave,
          );

          appendix.missoes.add(newMissionId);
          previousMissionIdForChain = newMissionId;
        }
      }

      final roadmapDetails = RoadmapDetailModel(
        id: roadmapId,
        subtemas: subthemes,
      );

      await _journeyPersistenceGateway.saveRoadmapDetails(
        params.userId,
        roadmapId,
        roadmapDetails,
      );
      await _journeyPersistenceGateway.updateRoadmapGenerationState(
        params.userId,
        roadmapId,
        status: 'ready',
      );

      await _journeyAnalyticsGateway.logJourneyCreated(params.tema);

      return CreateJourneyResult(
        roadmapId: roadmapId,
        subthemes: subthemes,
      );
    } catch (error) {
      await _journeyPersistenceGateway.updateRoadmapGenerationState(
        params.userId,
        roadmapId,
        status: 'failed',
        errorMessage: error.toString(),
      );
      rethrow;
    }
  }
}
