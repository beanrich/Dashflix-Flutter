// 版本更新
import 'package:dashflix/config.dart';
import 'package:package_info_plus/package_info_plus.dart';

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

  // 判斷: 是否需要升級
  bool isNeedUpgrade() {
    // 防呆
    if (latestVersion.isEmpty) return false;
    if (packageInfo.version.isEmpty) return false;

    // 格式化版本號字符串
    String targetVersion = latestVersion;
    targetVersion = targetVersion.replaceAll('v', '');
    targetVersion = targetVersion.replaceAll('V', '');
    String currentVersion = packageInfo.version;
    currentVersion = currentVersion.replaceAll('v', '');
    currentVersion = currentVersion.replaceAll('V', '');

    // 轉化本地版本號為 List<int>
    var currentSplit = currentVersion.split('.');
    List<int> currentValue = [];
    for (var i = 0; i < currentSplit.length; i++) {
      currentValue.add(int.tryParse(currentSplit[i]) ?? 0);
    }

    // 轉化目標版本號為 List<int>
    var targetSplit = targetVersion.split('.');
    List<int> targetValues = [];
    for (var i = 0; i < targetSplit.length; i++) {
      targetValues.add(int.tryParse(targetSplit[i]) ?? 0);
    }

    // 比較最高位
    if (targetValues[0] > currentValue[0]) {
      return true;
    }

    // 比較中間位
    if (targetValues[0] == currentValue[0]) {
      if (targetValues[1] > currentValue[1]) {
        return true;
      }

      // 比較最末位
      if (targetValues[1] == currentValue[1]) {
        if (targetValues[2] > currentValue[2]) {
          return true;
        }
      }
    }

    return false;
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
