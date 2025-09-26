// 登錄
class LoginModel {
  String uid = '';
  String session = '';
  int isNew = 0;
  int bindSocialAward = 0;
  int adShow = 0;
  int isBindSocial = 0;
  int hasPayment = 0;
  String resourceVersionUrl = '';

  LoginModel();
  LoginModel.fromJson(Map<String, dynamic> map) {
    uid = map['uid'] ?? '';
    session = map['session'] ?? '';
    isNew = map['isNew'] ?? '';
    bindSocialAward = map['bind_social_award'] ?? 0;
    adShow = map['adShow'] ?? 0;
    isBindSocial = map['isBindSocial'] ?? 0;
    hasPayment = map['hasPayment'] ?? 0;
    resourceVersionUrl = map['resource_version_url'] ?? '';
  }
}
