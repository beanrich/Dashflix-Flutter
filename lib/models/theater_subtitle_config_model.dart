class TheaterSubtitleConfigModel {
  String pathPattern = '';
  List<String> supportLanguages = [];

  TheaterSubtitleConfigModel();
  TheaterSubtitleConfigModel.fromJson(Map<String, dynamic> map) {
    pathPattern = map['path_pattern'] ?? '';

    var data = map['support_languages'] ?? [];
    for (var datum in data) {
      supportLanguages.add(datum);
    }
  }
}
