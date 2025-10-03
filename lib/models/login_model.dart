// 登錄
class LoginModel {
  String uid = '';
  String session = '';
  int isNew = 0;
  int isVip = 0;
  int bindSocialAward = 0;
  int adShow = 0;
  int isBindSocial = 0;
  int hasPayment = 0;
  String resourceVersionUrl = '';

  LoginModel();
  LoginModel.fromJson(Map<String, dynamic> map) {
    dynamic data = map['uid'];
    if (data is String) {
      uid = data;
    } else if (data is int) {
      uid = data.toString();
    } else {
      uid = '';
    }

    uid = map['uid'].toString();
    session = map['session'] ?? '';
    isNew = map['isNew'] ?? 0;
    isVip = map['isVip'] ?? 0;
    bindSocialAward = map['bind_social_award'] ?? 0;
    adShow = map['adShow'] ?? 0;
    isBindSocial = map['isBindSocial'] ?? 0;
    hasPayment = map['hasPayment'] ?? 0;
    resourceVersionUrl = map['resource_version_url'] ?? '';
  }
}
