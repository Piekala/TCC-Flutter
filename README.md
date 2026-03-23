# GOTD

Aplicativo Flutter de gamificação com temática RPG, usando Firebase, GetX e geração assistida por IA para criar jornadas e missões.

## Execução

O app usa a chave do Gemini via `--dart-define`.

```bash
flutter run --dart-define=GEMINI_API_KEY=sua_chave_gemini_aqui
```

Arquivo de referência:

- [example.env](./example.env)

## Estrutura atual

```text
lib/
  app/
    core/
    data/
      models/
      services/
    features/
      auth/
        presentation/
      equipment/
        presentation/
      home/
        presentation/
      journeys/
        presentation/
        application/
        domain/
      missions/
        presentation/
        application/
        domain/
      player/
        presentation/
        application/
      ranking/
        presentation/
      settings/
        presentation/
      shared/
        presentation/
        infrastructure/
```

Documentação complementar:

- [architecture.md](./architecture.md)
- [conventions.md](./conventions.md)

## Situação da arquitetura

O projeto está em migração para uma organização por feature. Hoje a navegação principal, a maior parte da apresentação e os testes ativos já usam `features/...` como fonte de verdade.

Os wrappers de `lib/app/modules` foram removidos do código-fonte. Se ainda existirem diretórios vazios dessa estrutura no workspace, eles são apenas resíduo de organização e não fazem mais parte do caminho oficial do app.

## Schema canônico atual

O contrato abaixo é o alvo do sistema. Os models ainda mantêm compatibilidade legada em leitura para continuar aceitando dados antigos, mas a escrita nova já prioriza apenas os campos canônicos.

### Roadmap

Persistido em `users/{userId}/roadmaps/{roadmapId}`.

```json
{
  "tema": "Academia",
  "descricao": "Estudo",
  "criadoPor": "IA",
  "subtemas": [],
  "totalMissionsCount": 0,
  "completedMissionsCount": 0,
  "createdAt": "serverTimestamp"
}
```

Compatibilidade temporária:

- `title` -> `tema`
- `category` -> `descricao`

Referência:

- [roadmap_model.dart](./lib/app/data/models/roadmap_model.dart)

### Roadmap details

Persistido em `users/{userId}/roadmaps/{roadmapId}/details/data`.

```json
{
  "subtemas": [
    {
      "id": "subtema_1",
      "nome": "Fundamentos",
      "descricao": "Base conceitual da jornada",
      "ordem": 1,
      "apendices": [
        {
          "id": "apendice_1",
          "titulo": "Introdução",
          "descricao": "Primeiros passos",
          "missoes": ["mission_1"]
        }
      ]
    }
  ],
  "lastUpdated": "serverTimestamp"
}
```

Referências:

- [roadmap_detail_model.dart](./lib/app/data/models/roadmap_detail_model.dart)
- [subtheme_model.dart](./lib/app/data/models/subtheme_model.dart)
- [appendix_model.dart](./lib/app/data/models/appendix_model.dart)

### Mission

Persistido em:

- `users/{userId}/roadmaps/{roadmapId}/missions/{missionId}`
- `users/{userId}/dailyMissions/{missionId}`

```json
{
  "titulo": "Missão dos Fundamentos",
  "descricaoReal": "Descrição objetiva da atividade",
  "descricaoFantasia": "Descrição em linguagem RPG",
  "dialogos": ["...", "..."],
  "atributosDND": {
    "Inteligência": 2,
    "Sabedoria": 1
  },
  "itemRecompensa": {
    "id": "item_abc",
    "nome": "Grimório Inicial",
    "descricao": "Um tomo introdutório",
    "tipo": "equipamento",
    "efeitos": {
      "Inteligência": 1
    },
    "imageUrl": "https://...",
    "slot": "mainHand"
  },
  "xp": 100,
  "itemRequisito": null,
  "previousMissionId": null,
  "dificuldade": "Médio",
  "status": "Disponível",
  "narrativa": {
    "titulo": "Chamado do Mestre",
    "descricao": "Descrição narrativa",
    "dialogos": ["...", "..."]
  },
  "concluida": false,
  "createdAt": "serverTimestamp"
}
```

Compatibilidade temporária:

- `nomeFantasia` -> `titulo`
- `descricao` -> `descricaoReal`
- `recompensaItem` -> `itemRecompensa`
- `recompensaXp` -> `xp`
- `itemRequeridoId` -> `itemRequisito`

Referências:

- [mission_model.dart](./lib/app/data/models/mission_model.dart)
- [item_model.dart](./lib/app/data/models/item_model.dart)

### Player stats

Persistido em `users/{userId}/playerData/stats`.

```json
{
  "displayName": "Aventureiro",
  "level": 1,
  "currentXp": 0,
  "xpToNextLevel": 100,
  "totalXp": 0,
  "atributos": {
    "Força": 10,
    "Destreza": 10,
    "Constituição": 10,
    "Inteligência": 10,
    "Sabedoria": 10,
    "Carisma": 10
  },
  "equippedItems": {},
  "dailyLastReset": null,
  "lastUpdated": "serverTimestamp"
}
```

## Fluxos principais

### Criar jornada

1. A UI chama `JourneysController`.
2. O controller chama `CreateJourneyUseCase`.
3. O caso de uso pede a estrutura ao Gemini.
4. Para cada apêndice, gera uma missão.
5. O payload da missão é validado e normalizado antes de virar model.
6. Persiste roadmap, missões e detalhes.
7. Registra analytics.

Referências:

- [journeys_controller.dart](./lib/app/features/journeys/presentation/journeys/journeys_controller.dart)
- [create_journey_use_case.dart](./lib/app/features/journeys/application/create_journey_use_case.dart)
- [gemini_service.dart](./lib/app/data/services/gemini_service.dart)

### Concluir missão

1. A UI chama `MissionDetailsController`.
2. O controller chama `CompleteMissionUseCase`.
3. O caso de uso delega para `FirestoreService`.
4. O serviço conclui a missão e aplica recompensa em transação.
5. O caso de uso registra analytics.

Referências:

- [mission_details_controller.dart](./lib/app/features/missions/presentation/mission_details/mission_details_controller.dart)
- [complete_mission_use_case.dart](./lib/app/features/missions/application/complete_mission_use_case.dart)
- [firestore_service.dart](./lib/app/data/services/firestore_service.dart)

## Prompts de IA

Os prompts operacionais ficam no código:

- [journey_prompt_templates.dart](./lib/app/features/journeys/domain/prompts/journey_prompt_templates.dart)
- [mission_prompt_templates.dart](./lib/app/features/missions/domain/prompts/mission_prompt_templates.dart)

A validação e padronização do payload gerado pela IA passam por:

- [validate_generated_mission_payload.dart](./lib/app/features/missions/application/validate_generated_mission_payload.dart)
- [validate_generated_roadmap_structure.dart](./lib/app/features/journeys/application/validate_generated_roadmap_structure.dart)
- [normalize_dnd_attribute_map.dart](./lib/app/features/shared/application/normalize_dnd_attribute_map.dart)

## Testes

Testes unitários e de apresentação já adicionados:

- [create_journey_use_case_test.dart](./test/features/journeys/application/create_journey_use_case_test.dart)
- [group_missions_by_subtheme_test.dart](./test/features/journeys/application/group_missions_by_subtheme_test.dart)
- [normalize_journey_submission_test.dart](./test/features/journeys/application/normalize_journey_submission_test.dart)
- [validate_generated_roadmap_structure_test.dart](./test/features/journeys/application/validate_generated_roadmap_structure_test.dart)
- [complete_mission_use_case_test.dart](./test/features/missions/application/complete_mission_use_case_test.dart)
- [calculate_mission_completion_state_test.dart](./test/features/missions/application/calculate_mission_completion_state_test.dart)
- [normalize_daily_submission_test.dart](./test/features/missions/application/normalize_daily_submission_test.dart)
- [normalize_generated_mission_payload_test.dart](./test/features/missions/application/normalize_generated_mission_payload_test.dart)
- [normalize_dnd_attribute_map_test.dart](./test/features/shared/application/normalize_dnd_attribute_map_test.dart)
- [calculate_player_progression_test.dart](./test/features/player/application/calculate_player_progression_test.dart)
- [filter_attribute_effects_test.dart](./test/features/player/application/filter_attribute_effects_test.dart)
- [create_character_controller_test.dart](./test/features/player/presentation/create_character/create_character_controller_test.dart)
- [player_sheet_controller_test.dart](./test/features/player/presentation/player_sheet/player_sheet_controller_test.dart)
- [login_controller_test.dart](./test/features/auth/presentation/login/login_controller_test.dart)
- [register_controller_test.dart](./test/features/auth/presentation/register/register_controller_test.dart)
- [forgot_password_controller_test.dart](./test/features/auth/presentation/forgot_password/forgot_password_controller_test.dart)
- [home_controller_test.dart](./test/features/home/presentation/home/home_controller_test.dart)
- [settings_controller_test.dart](./test/features/settings/presentation/settings/settings_controller_test.dart)
- [ai_json_parser_test.dart](./test/features/shared/infrastructure/ai/ai_json_parser_test.dart)

Observação:

- no ambiente atual, `flutter test`, `dart analyze` e `dart format` têm estourado timeout, então a suíte ainda precisa ser validada em execução normal

## Pendências importantes

- ampliar a validação do payload da IA também para roadmap e subtemas, não só missões
- avaliar extrair acesso bruto ao inventário e ranking para repositórios dedicados
- continuar reduzindo duplicação visual em telas e popups remanescentes
- remover diretórios residuais da estrutura antiga quando o ambiente permitir essa limpeza final
- ampliar o uso do status de geração de jornada; hoje já existe `generating`, `ready` e `failed`
- mover gradualmente entidades centrais de `data/models` para `features/.../domain`
