class JourneyPromptTemplates {
  const JourneyPromptTemplates._();

  static String buildRoadmapStructurePrompt(String theme, String objective) => """
Para a jornada '$theme' com o objetivo final de '$objective', crie um roadmap de aprendizado gradual em português.
O roadmap deve conter de 3 a 5 subtemas principais em ordem linear de aprendizado.
Cada subtema deve ter de 2 a 4 apêndices que são tópicos mais específicos dentro daquele subtema.

Retorne APENAS um array JSON válido:
[
  {
    "id": "subtema_1",
    "nome": "Nome do Subtema",
    "descricao": "Descrição do subtema",
    "ordem": 1,
    "apendices": [
      {
        "id": "apendice_1",
        "titulo": "Nome do Apêndice 1",
        "descricao": "Descrição do apêndice",
        "missoes": []
      },
      {
        "id": "apendice_2",
        "titulo": "Nome do Apêndice 2",
        "descricao": "Descrição do apêndice",
        "missoes": []
      }
    ]
  }
]
""";

  static String buildAppendixMissionPrompt(
    String mainTheme,
    String subtheme,
    String appendix,
  ) => """
Crie uma única missão detalhada e gamificada em português para a jornada '$mainTheme', focando no subtema '$subtheme' e especificamente no apêndice '$appendix'.
A missão deve ter:
- 'titulo'
- 'descricaoReal' (educativa e objetiva)
- 'descricaoFantasia' (gamificada)
- 'dificuldade': "Fácil", "Médio" ou "Difícil"
- 'status': "Disponível"
- 'dialogos': array de 2-3 frases
- 'atributosDND': objeto com 2-3 atributos dentre ("forca", "destreza", "constituicao", "inteligencia", "sabedoria", "carisma") e valores inteiros
- 'xp': valor numérico entre 0 e 100
- 'itemRecompensa': opcional, podendo ser null. Se existir, inclua:
  - 'nome', 'descricao', 'tipo', 'imageUrl'
  - 'efeitos': objeto usando apenas ("forca", "destreza", "constituicao", "inteligencia", "sabedoria", "carisma"), exceto 'cura' se for consumivel
  - 'slot': opcional, um de: 'head', 'chest', 'legs', 'mainHand', 'offHand', 'accessory'
- 'itemRequisito': null
- 'previousMissionId': null
- 'concluida': false
- 'narrativa': objeto com 'titulo', 'descricao' e 'dialogos'

Retorne APENAS um JSON válido, sem markdown, sem comentários e sem texto adicional:
{
  "titulo": "...",
  "descricaoReal": "...",
  "descricaoFantasia": "...",
  "xp": 100,
  "dificuldade": "Médio",
  "status": "Disponível",
  "dialogos": ["...", "..."],
  "atributosDND": {"inteligencia": 2, "sabedoria": 1},
  "itemRecompensa": {
    "nome": "...",
    "descricao": "...",
    "tipo": "equipamento",
    "imageUrl": "https://...",
    "efeitos": {"inteligencia": 2},
    "slot": "mainHand"
  },
  "itemRequisito": null,
  "previousMissionId": null,
  "concluida": false,
  "narrativa": {
    "titulo": "...",
    "descricao": "...",
    "dialogos": ["...", "..."]
  }
}
""";
}
