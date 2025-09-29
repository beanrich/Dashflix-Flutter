// 版本更新
class APIUpdateModel {
  String minimumVersion = ''; // 最低支持版本
  String latestVersion = ''; // 最新版本
  int forceUpdate = 0; // 是否強制更新 (0=否, 1=是)
  int isDisplay = 0; // 是否顯示更新彈窗 (0=否, 1=是)
  String updateUrl = '';
  UpdateLanguageModel en = UpdateLanguageModel();
  UpdateLanguageModel cn = UpdateLanguageModel();
  UpdateLanguageModel tc = UpdateLanguageModel();

  //
  APIUpdateModel();
  APIUpdateModel.fromJson(Map<String, dynamic> map) {
    minimumVersion = map['min_version'] ?? '';
    latestVersion = map['latest_version'] ?? '';
    forceUpdate = map['force_update'] ?? 0;
    isDisplay = map['isDisplay'] ?? 0;
    updateUrl = map['update_url'] ?? '';

    //
    Map<String, dynamic> data = {};
    data = map['EN'] ?? {};
    en = UpdateLanguageModel.fromJson(data);
    data = map['CN'] ?? {};
    cn = UpdateLanguageModel.fromJson(data);
    data = map['TC'] ?? {};
    tc = UpdateLanguageModel.fromJson(data);
  }
}

class UpdateLanguageModel {
  List<UpdateContentModel> updateContent = [];

  UpdateLanguageModel();
  UpdateLanguageModel.fromJson(Map<String, dynamic> map) {
    var data = map['update_content'] ?? [];

    for (var datum in data) {
      updateContent.add(UpdateContentModel.fromJson(datum));
    }
  }
}

class UpdateContentModel {
  String title = '';
  String imageUrl = '';
  String subtitle = '';

  UpdateContentModel();
  UpdateContentModel.fromJson(Map<String, dynamic> map) {
    title = map['title'] ?? '';
    imageUrl = map['imageUrl'] ?? '';
    subtitle = map['subtitle'] ?? '';
  }
}
