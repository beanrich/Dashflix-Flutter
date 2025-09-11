import 'package:dashflix/models/episode_detail_model.dart';

class EpisodeModel {
  int type = 0;
  int columType = 0;
  String title = '';
  List<EpisodeDetailModel> list = [];

  EpisodeModel.fromJson(Map<String, dynamic> map) {
    type = map['type'] ?? 0;
    columType = map['columType'] ?? 0;
    title = map['title'] ?? '';

    var data = map['list'] ?? [];
    for (var datum in data) {
      list.add(EpisodeDetailModel.from(datum));
    }
  }
}
