import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/roadmap_detail_model.dart';
import 'package:gotd/app/data/models/subtheme_model.dart';

Map<SubthemeModel, List<MissionModel>> groupMissionsBySubtheme(
  RoadmapDetailModel? details,
  List<MissionModel> missions,
) {
  final groupedMissions = <SubthemeModel, List<MissionModel>>{};
  if (details == null || details.subtemas.isEmpty) {
    return groupedMissions;
  }

  for (final subtheme in details.subtemas) {
    groupedMissions[subtheme] = [];
    for (final appendix in subtheme.apendices) {
      for (final missionId in appendix.missoes) {
        MissionModel? mission;
        for (final candidate in missions) {
          if (candidate.id == missionId) {
            mission = candidate;
            break;
          }
        }
        if (mission != null && !groupedMissions[subtheme]!.contains(mission)) {
          groupedMissions[subtheme]!.add(mission);
        }
      }
    }
  }

  return groupedMissions;
}
