import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/data/models/appendix_model.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/roadmap_detail_model.dart';
import 'package:gotd/app/data/models/subtheme_model.dart';
import 'package:gotd/app/features/journeys/application/create_journey_use_case.dart';
import 'package:gotd/app/features/journeys/domain/contracts/journey_creation_contracts.dart';

class _FakeJourneyGenerationGateway implements JourneyGenerationGateway {
  _FakeJourneyGenerationGateway({
    required this.subthemes,
    required this.generatedMission,
  });

  final List<SubthemeModel> subthemes;
  final MissionModel generatedMission;
  final List<String> appendixRequests = [];

  @override
  Future<MissionModel> generateAppendixMission(
    String mainTheme,
    String subtheme,
    String appendix,
  ) async {
    appendixRequests.add('$mainTheme|$subtheme|$appendix');
    return generatedMission;
  }

  @override
  Future<List<SubthemeModel>> generateRoadmapStructure(
    String theme,
    String objective,
  ) async {
    return subthemes;
  }
}

class _FakeJourneyPersistenceGateway implements JourneyPersistenceGateway {
  String? addedRoadmapUserId;
  String? addedRoadmapTitle;
  String? addedRoadmapCategory;
  String? generationStatus;
  String? generationError;
  int missionSaveCount = 0;
  final List<MissionModel> savedMissions = [];
  RoadmapDetailModel? savedDetails;

  @override
  Future<String> addMissionToRoadmap(
    String userId,
    String roadmapId,
    MissionModel mission,
  ) async {
    missionSaveCount++;
    savedMissions.add(mission);
    return 'mission-$missionSaveCount';
  }

  @override
  Future<String> addRoadmap(String userId, String title, String category) async {
    addedRoadmapUserId = userId;
    addedRoadmapTitle = title;
    addedRoadmapCategory = category;
    return 'roadmap-1';
  }

  @override
  Future<void> updateRoadmapGenerationState(
    String userId,
    String roadmapId, {
    required String status,
    String? errorMessage,
  }) async {
    generationStatus = status;
    generationError = errorMessage;
  }

  @override
  Future<void> saveRoadmapDetails(
    String userId,
    String roadmapId,
    RoadmapDetailModel details,
  ) async {
    savedDetails = details;
  }
}

class _FakeJourneyAnalyticsGateway implements JourneyAnalyticsGateway {
  String? createdTitle;

  @override
  Future<void> logJourneyCreated(String journeyTitle) async {
    createdTitle = journeyTitle;
  }
}

void main() {
  group('CreateJourneyUseCase', () {
    test('gera estrutura, salva missoes encadeadas e registra analytics', () async {
      final subthemes = [
        SubthemeModel(
          id: 'subtema-1',
          nome: 'Base',
          descricao: 'Fundamentos da jornada',
          ordem: 1,
          apendices: [
            AppendixModel(
              id: 'apendice-1',
              titulo: 'Intro',
              descricao: 'Introducao',
            ),
            AppendixModel(
              id: 'apendice-2',
              titulo: 'Pratica',
              descricao: 'Pratica guiada',
            ),
          ],
        ),
      ];
      final generatedMission = MissionModel(
        id: 'generated',
        titulo: 'Missao',
        descricaoReal: 'Descricao',
        descricaoFantasia: 'Fantasia',
        dialogos: const ['Oi'],
        atributosDND: const {'Inteligência': 2},
        xp: 80,
      );
      final generation = _FakeJourneyGenerationGateway(
        subthemes: subthemes,
        generatedMission: generatedMission,
      );
      final persistence = _FakeJourneyPersistenceGateway();
      final analytics = _FakeJourneyAnalyticsGateway();
      final useCase = CreateJourneyUseCase(
        journeyPersistenceGateway: persistence,
        journeyGenerationGateway: generation,
        journeyAnalyticsGateway: analytics,
        delay: (_) async {},
      );

      final result = await useCase(
        const CreateJourneyParams(
          userId: 'user-1',
          tema: 'Academia',
          descricao: 'Estudo',
        ),
      );

      expect(result.roadmapId, 'roadmap-1');
      expect(persistence.addedRoadmapUserId, 'user-1');
      expect(persistence.addedRoadmapTitle, 'Academia');
      expect(persistence.addedRoadmapCategory, 'Estudo');
      expect(persistence.missionSaveCount, 2);
      expect(persistence.savedMissions.first.previousMissionId, isNull);
      expect(persistence.savedMissions.last.previousMissionId, 'mission-1');
      expect(
        persistence.savedDetails?.subtemas.first.apendices
            .map((a) => a.missoes.single)
            .toList(),
        ['mission-1', 'mission-2'],
      );
      expect(
        generation.appendixRequests,
        ['Academia|Base|Intro', 'Academia|Base|Pratica'],
      );
      expect(analytics.createdTitle, 'Academia');
      expect(persistence.generationStatus, 'ready');
      expect(persistence.generationError, isNull);
    });

    test('marca roadmap como failed quando geracao de missao quebra', () async {
      final subthemes = [
        SubthemeModel(
          id: 'subtema-1',
          nome: 'Base',
          descricao: 'Fundamentos da jornada',
          ordem: 1,
          apendices: [
            AppendixModel(
              id: 'apendice-1',
              titulo: 'Intro',
              descricao: 'Introducao',
            ),
          ],
        ),
      ];
      final generation = _FailingJourneyGenerationGateway(subthemes: subthemes);
      final persistence = _FakeJourneyPersistenceGateway();
      final analytics = _FakeJourneyAnalyticsGateway();
      final useCase = CreateJourneyUseCase(
        journeyPersistenceGateway: persistence,
        journeyGenerationGateway: generation,
        journeyAnalyticsGateway: analytics,
        delay: (_) async {},
      );

      await expectLater(
        () => useCase(
          const CreateJourneyParams(
            userId: 'user-1',
            tema: 'Academia',
            descricao: 'Estudo',
          ),
        ),
        throwsException,
      );

      expect(persistence.generationStatus, 'failed');
      expect(persistence.generationError, isNotNull);
    });
  });
}

class _FailingJourneyGenerationGateway implements JourneyGenerationGateway {
  _FailingJourneyGenerationGateway({required this.subthemes});

  final List<SubthemeModel> subthemes;

  @override
  Future<MissionModel> generateAppendixMission(
    String mainTheme,
    String subtheme,
    String appendix,
  ) async {
    throw Exception('falha simulada');
  }

  @override
  Future<List<SubthemeModel>> generateRoadmapStructure(
    String theme,
    String objective,
  ) async {
    return subthemes;
  }
}
