// lib/models/mission_dialog_model.dart
class MissaoDialogoModel {
  final String personagemImg; // caminho em assets ou url
  final List<String> conversas;
  bool concluidoDialogo;

  MissaoDialogoModel({
    required this.personagemImg,
    required this.conversas,
    this.concluidoDialogo = false,
  });
}
