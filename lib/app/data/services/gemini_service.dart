import 'package:gotd/app/core/constants/api_constants.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/subtheme_model.dart';
import 'package:gotd/app/features/journeys/application/validate_generated_roadmap_structure.dart';
import 'package:gotd/app/features/journeys/domain/contracts/journey_creation_contracts.dart';
import 'package:gotd/app/features/journeys/domain/prompts/journey_prompt_templates.dart';
import 'package:gotd/app/features/missions/application/normalize_generated_mission_payload.dart';
import 'package:gotd/app/features/missions/domain/prompts/mission_prompt_templates.dart';
import 'package:gotd/app/features/shared/infrastructure/ai/ai_json_parser.dart';
import 'package:gotd/app/features/shared/infrastructure/ai/ai_text_generation_client.dart';
import 'package:gotd/app/features/shared/infrastructure/id/random_id_generator.dart';

class GeminiService implements JourneyGenerationGateway {
  GeminiService({
    AiJsonParser parser = const AiJsonParser(),
    RandomIdGenerator? idGenerator,
  })  : _parser = parser,
        _idGenerator = idGenerator ?? RandomIdGenerator() {
    if (ApiConstants.geminiApiKey.isEmpty) {
      throw Exception(
        'GEMINI_API_KEY nao configurada. Use '
        '--dart-define=GEMINI_API_KEY=sua_chave.',
      );
    }

    _client = AiTextGenerationClient(
      model: _modelName,
      apiKey: ApiConstants.geminiApiKey,
    );
  }

  final AiJsonParser _parser;
  final RandomIdGenerator _idGenerator;
  late final AiTextGenerationClient _client;
  final String _modelName = 'gemini-2.5-flash';

  Future<String> _generateText(String prompt) async {
    return _client.generateText(prompt);
  }

  Future<Map<String, dynamic>> _generateObject(String prompt) async {
    final text = await _generateText(prompt);
    return _parser.parseObject(text);
  }

  Future<List<dynamic>> _generateList(String prompt) async {
    final text = await _generateText(prompt);
    return _parser.parseList(text);
  }

  Future<MissionModel> generateDailyMission(String theme) async {
    final responseMap = await _generateObject(
      MissionPromptTemplates.buildDailyMissionPrompt(theme),
    );
    final normalizedPayload = normalizeGeneratedMissionPayload(
      responseMap,
      generatedItemId: _idGenerator.generate(20),
      forceNoRequirements: true,
    );
    return MissionModel.fromJson(normalizedPayload);
  }

  @override
  Future<List<SubthemeModel>> generateRoadmapStructure(
    String theme,
    String objective,
  ) async {
    final jsonResponse = await _generateList(
      JourneyPromptTemplates.buildRoadmapStructurePrompt(theme, objective),
    );

    return jsonResponse
        .asMap()
        .entries
        .map(
          (entry) => SubthemeModel.fromJson(
            validateGeneratedRoadmapSubtheme(
              Map<String, dynamic>.from(entry.value as Map),
              fallbackOrder: entry.key + 1,
            ),
          ),
        )
        .toList();
  }

  @override
  Future<MissionModel> generateAppendixMission(
    String mainTheme,
    String subtheme,
    String appendix,
  ) async {
    final responseMap = await _generateObject(
      JourneyPromptTemplates.buildAppendixMissionPrompt(
        mainTheme,
        subtheme,
        appendix,
      ),
    );
    final normalizedPayload = normalizeGeneratedMissionPayload(
      responseMap,
      generatedItemId: _idGenerator.generate(20),
      forceNoRequirements: true,
    );
    return MissionModel.fromJson(normalizedPayload);
  }
}
