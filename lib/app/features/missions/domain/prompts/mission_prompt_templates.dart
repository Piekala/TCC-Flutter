class MissionPromptTemplates {
  const MissionPromptTemplates._();

  static String buildDailyMissionPrompt(String theme) => """
Crie uma única missão diária detalhada e gamificada em português, baseada no tema '$theme', com elementos de D&D para um personagem evoluir.
A missão deve conter:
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
  "xp": 50,
  "dificuldade": "Fácil",
  "status": "Disponível",
  "dialogos": ["...", "..."],
  "atributosDND": {"sabedoria": 1, "carisma": 1},
  "itemRecompensa": {
    "nome": "...",
    "descricao": "...",
    "tipo": "equipamento",
    "imageUrl": "https://...",
    "efeitos": {"sabedoria": 1},
    "slot": "head"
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
