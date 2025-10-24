class SearchHintTextModel {
  int categoryId = 0;
  String categoryName = '';
  String language = '';
  int sort = 0;
  bool show = false;

  SearchHintTextModel();
  SearchHintTextModel.fromJson(Map<String, dynamic> map) {
    categoryId = map['categoryId'] ?? 0;
    categoryName = map['categoryName'] ?? '';
    language = map['language'] ?? '';
    sort = map['sort'] ?? 0;
    show = map['show'] ?? false;
  }
}
